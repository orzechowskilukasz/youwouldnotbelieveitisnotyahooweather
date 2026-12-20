import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/background_refresh.dart';
import '../../domain/location.dart';
import '../../domain/widget_config.dart';
import '../../widgets_sync/home_widget_sync.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/weather_icon.dart';
import 'util_scaffold.dart';
import '../../l10n/l10n.dart';

/// Native side: `WidgetConfigChannel.kt`.
class WidgetConfigBridge {
  static const _ch = MethodChannel('pl.piekielko.pogoda/widget_config');

  /// The widget the launcher opened the settings for, or null.
  static Future<({int id, WidgetKind kind, bool isNew})?> launchArgs() async {
    final m = await _ch.invokeMapMethod<String, Object?>('launchArgs');
    final kind = WidgetKind.parse(m?['kind'] as String?);
    if (m == null || kind == null) return null;
    return (id: m['id']! as int, kind: kind, isNew: m['isNew'] == true);
  }

  static Future<List<({int id, WidgetKind kind})>> placed() async {
    if (!Platform.isAndroid) return const [];
    final list = await _ch.invokeListMethod<Map<Object?, Object?>>('placed') ?? const [];
    return [
      for (final m in list)
        if (WidgetKind.parse(m['kind'] as String?) case final k?) (id: m['id']! as int, kind: k),
    ];
  }

  static Future<WidgetConfig> getConfig(int id) async =>
      WidgetConfig.fromMap(await _ch.invokeMapMethod<Object?, Object?>('getConfig', {'id': id}));

  static Future<void> setConfig(int id, WidgetConfig c) => _ch.invokeMethod('setConfig', {'id': id, ...c.toMap()});

  /// Closes the launcher's settings screen (with "OK").
  static Future<void> finish() => _ch.invokeMethod('finish');
}

/// Pages a widget can show, without asking for the location (the settings
/// screen may run in its own activity, opened from the launcher).
final widgetPlacesProvider =
    Provider<List<Place>>((ref) => storedPages(ref.watch(settingsRepositoryProvider)));

/// The original's "Ustawienia widżetu": a preview, the options of this kind
/// of widget, the place and "Utwórz widżet" / "Gotowe".
class WidgetConfigScreen extends ConsumerStatefulWidget {
  const WidgetConfigScreen(
      {super.key, required this.widgetId, required this.kind, this.isNew = false, this.fromLauncher = false});
  final int widgetId;
  final WidgetKind kind;
  final bool isNew, fromLauncher;

  @override
  ConsumerState<WidgetConfigScreen> createState() => _WidgetConfigScreenState();
}

class _WidgetConfigScreenState extends ConsumerState<WidgetConfigScreen> {
  WidgetConfig? _config;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    WidgetConfigBridge.getConfig(widget.widgetId).then((c) {
      if (mounted) setState(() => _config = c);
    }).catchError((Object _) {
      if (mounted) setState(() => _config = const WidgetConfig());
    });
  }

  /// The place shown: the chosen one if it still exists, else the first page.
  Place? _place(List<Place> places, WidgetConfig c) {
    if (places.isEmpty) return null;
    return places.firstWhere((p) => p.id == c.place, orElse: () => places.first);
  }

  Future<void> _save(List<Place> places) async {
    final c = _config!;
    setState(() => _saving = true);
    // Make sure the widget has data for its place before it draws.
    final place = _place(places, c);
    if (place != null) {
      try {
        final f = await ref.read(forecastProvider(place).future).timeout(const Duration(seconds: 20));
        final sync = HomeWidgetSync();
        await sync.sync(place, f, ref.read(settingsProvider), firstId: places.first.id);
        final photo = await ref.read(photoProvider(place).future).timeout(const Duration(seconds: 20));
        if (photo != null) await sync.syncPhoto(place, photo);
      } catch (_) {
        // Offline: the widget's own refresh fills it in later.
      }
    }
    // A choice equal to the first page is stored as "follow the first page".
    final stored = c.place == null || c.place == places.firstOrNull?.id ? c.copyWith(place: () => null) : c;
    await WidgetConfigBridge.setConfig(widget.widgetId, stored);
    if (!mounted) return;
    if (widget.fromLauncher) {
      await WidgetConfigBridge.finish();
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = _config;
    final places = ref.watch(widgetPlacesProvider);
    final kind = widget.kind;
    if (c == null) return UtilScaffold(title: l10n.widgetSettings, body: const SizedBox.shrink());
    final place = _place(places, c);

    Widget check(String label, bool value, ValueChanged<bool> onChanged) => CheckboxListTile(
          value: value,
          onChanged: (v) => setState(() => onChanged(v ?? value)),
          activeColor: S.toggleBlue,
          controlAffinity: ListTileControlAffinity.leading,
          title: Text(label, style: S.md().copyWith(fontSize: 16)),
        );

    return UtilScaffold(
      title: l10n.widgetSettings,
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                _Preview(kind: kind, place: place, config: c),
                if (kind.hasPhoto)
                  check(l10n.showPhoto, c.photo, (v) => _config = c.copyWith(photo: v)),
                if (kind.hasBackground)
                  check(l10n.showBackground, c.background, (v) => _config = c.copyWith(background: v)),
                if (kind.hasHiLo)
                  check(l10n.showHighLow, c.hiLo, (v) => _config = c.copyWith(hiLo: v)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
                  child: Text(l10n.location, style: S.md(color: S.lowBlue, w: FontWeight.w600).copyWith(fontSize: 14)),
                ),
                if (places.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(l10n.openAppAddPlace, style: S.md(color: const Color(0xFFAAAAAA))),
                  ),
                RadioGroup<String>(
                  groupValue: place?.id,
                  onChanged: (v) => setState(() => _config = c.copyWith(place: () => v)),
                  child: Column(
                    children: [
                      for (final p in places)
                        RadioListTile<String>(
                          value: p.id,
                          activeColor: S.toggleBlue,
                          title: Text(p.isCurrent ? l10n.currentLocation : p.name,
                              style: S.md().copyWith(fontSize: 16)),
                          subtitle: p.isCurrent
                              ? Text(p.name, style: S.md(color: const Color(0xFFAAAAAA)))
                              : null,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: S.toggleBlue,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(2)),
                  ),
                  onPressed: _saving ? null : () => _save(places),
                  child: _saving
                      ? const SizedBox.square(
                          dimension: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : Text(widget.isNew ? l10n.createWidget : l10n.done, style: S.lg()),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A Flutter drawing of the widget over a plain "wallpaper", so the effect
/// of each option is visible before saving.
class _Preview extends ConsumerWidget {
  const _Preview({required this.kind, required this.place, required this.config});
  final WidgetKind kind;
  final Place? place;
  final WidgetConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = place;
    final f = p == null ? null : ref.watch(forecastProvider(p)).value;
    final photo = p == null || !config.photo || !kind.hasPhoto ? null : ref.watch(photoProvider(p)).value;
    final u = ref.watch(unitsProvider);
    final (w, h) = switch (kind) {
      WidgetKind.small => (96.0, 96.0),
      WidgetKind.bar => (320.0, 84.0),
      WidgetKind.large || WidgetKind.clock => (320.0, 168.0),
    };
    final usePhoto = kind.hasPhoto && config.photo;
    final decoration = usePhoto
        ? const BoxDecoration(color: Color(0xFF34527E))
        : (!kind.hasBackground || config.background)
            ? const BoxDecoration(color: Color(0x40000000))
            : const BoxDecoration();

    final temp = f == null ? '--°' : u.deg(f.current.temperature);
    final icon = f == null
        ? const SizedBox.square(dimension: 30)
        : WeatherIcon(kind: f.current.condition.icon, isDay: f.current.isDay, size: kind == WidgetKind.small ? 30 : 40);
    final name = Text(p?.name ?? 'Pogoda',
        maxLines: 1, overflow: TextOverflow.ellipsis, style: S.md(shadow: true).copyWith(fontSize: 13));
    final desc = f == null
        ? const SizedBox.shrink()
        : Text(f.current.condition.description(isDay: f.current.isDay),
            maxLines: 1, overflow: TextOverflow.ellipsis, style: S.md(shadow: true));

    final content = switch (kind) {
      WidgetKind.small => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [icon, Text(temp, style: S.lg(shadow: true).copyWith(fontSize: 22)), name],
        ),
      WidgetKind.bar => Row(
          children: [
            icon,
            const SizedBox(width: 10),
            Text(temp, style: S.lg(shadow: true).copyWith(fontSize: 34, fontWeight: FontWeight.w300)),
            const SizedBox(width: 12),
            Expanded(child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [name, desc])),
          ],
        ),
      WidgetKind.large || WidgetKind.clock => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(child: name),
              if (kind == WidgetKind.clock)
                Text('12:00', style: S.lg(shadow: true).copyWith(fontSize: 28, fontWeight: FontWeight.w300)),
            ]),
            const Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(temp, style: S.lg(shadow: true).copyWith(fontSize: 54, fontWeight: FontWeight.w200, height: 1)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      icon,
                      desc,
                      if (kind.hasHiLo && config.hiLo && f != null)
                        Text('↑ ${u.deg(f.today.max)}   ↓ ${u.deg(f.today.min)}', style: S.md(shadow: true)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
    };

    return Container(
      height: h + 40,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4A6B8F), Color(0xFF2B3F5C)],
        ),
      ),
      child: FittedBox(
        child: Container(
          width: w,
          height: h,
          clipBehavior: Clip.antiAlias,
          decoration: decoration.copyWith(borderRadius: BorderRadius.circular(8)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (usePhoto && photo != null) ...[
                Image(image: CachedNetworkImageProvider(photo.url), fit: BoxFit.cover),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x44000000), Color(0x00000000), Color(0x66000000)],
                    ),
                  ),
                ),
              ],
              Padding(padding: const EdgeInsets.all(8), child: content),
            ],
          ),
        ),
      ),
    );
  }
}

/// Settings → "Ustawienia widżetu": the widgets on the home screen.
class WidgetListScreen extends ConsumerStatefulWidget {
  const WidgetListScreen({super.key});

  @override
  ConsumerState<WidgetListScreen> createState() => _WidgetListScreenState();
}

class _WidgetListScreenState extends ConsumerState<WidgetListScreen> {
  List<({int id, WidgetKind kind, WidgetConfig config})>? _items;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final placed = await WidgetConfigBridge.placed();
      final items = [
        for (final w in placed) (id: w.id, kind: w.kind, config: await WidgetConfigBridge.getConfig(w.id)),
      ];
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _items = const []);
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    final places = ref.watch(widgetPlacesProvider);
    String placeName(WidgetConfig c) {
      if (places.isEmpty) return '';
      final p = places.firstWhere((p) => p.id == c.place, orElse: () => places.first);
      return p.isCurrent ? l10n.currentLocation : p.name;
    }

    return UtilScaffold(
      title: l10n.widgetSettings,
      body: items == null
          ? const SizedBox.shrink()
          : items.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.noWidgets,
                    style: S.md(color: const Color(0xFFAAAAAA)).copyWith(fontSize: 15),
                  ),
                )
              : ListView(
                  children: [
                    for (final w in items)
                      UtilRow(
                        onTap: () async {
                          await Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => WidgetConfigScreen(widgetId: w.id, kind: w.kind)));
                          _load();
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(w.kind.label, style: S.lg()),
                            Text(placeName(w.config),
                                style: S.md(color: const Color(0xFFAAAAAA)).copyWith(fontSize: 12)),
                          ],
                        ),
                      ),
                  ],
                ),
    );
  }
}
