import 'dart:math';
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../domain/alert.dart';
import '../../domain/location.dart';
import '../../domain/photo.dart';
import '../../domain/settings.dart';
import '../../domain/weather.dart';
import '../cards/details_card.dart';
import '../cards/forecast_card.dart';
import '../cards/map_card.dart';
import '../cards/precipitation_card.dart';
import '../cards/sun_moon_card.dart';
import '../cards/wind_pressure_card.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/near_term_graph.dart';
import '../widgets/sad_cloud.dart';
import '../widgets/weather_icon.dart';
import '../widgets/wind_chill.dart';
import 'alert_screen.dart';
import '../../l10n/l10n.dart';

/// One location: photo background (blurring as you scroll), the
/// current-conditions header, and the module list.
class LocationPage extends ConsumerStatefulWidget {
  const LocationPage({super.key, required this.place, this.pager, this.index = 0});
  final Place place;

  /// The pager this page sits in, and its position there; drives the photo
  /// parallax while swiping between locations.
  final PageController? pager;
  final int index;

  @override
  ConsumerState<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends ConsumerState<LocationPage> with AutomaticKeepAliveClientMixin {
  final _scroll = ScrollController();
  final _blur = ValueNotifier<double>(0);
  final _scrollY = ValueNotifier<double>(0);

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final h = MediaQuery.sizeOf(context).height;
      _blur.value = (_scroll.offset / (h * 0.5)).clamp(0.0, 1.0);
      _scrollY.value = _scroll.offset;
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    _blur.dispose();
    _scrollY.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final place = widget.place;
    final status = place.isCurrent ? ref.watch(locationStatusProvider) : LocationStatus.ok;
    if (locationBlocked(status)) {
      return Stack(
        fit: StackFit.expand,
        children: [
          _Background(photo: null, forecast: null, blur: _blur, scrollY: _scrollY, pager: widget.pager, index: widget.index),
          _LocationBlocked(status: status),
        ],
      );
    }
    final forecast = ref.watch(forecastProvider(place));
    final photo = ref.watch(photoProvider(place)).value;
    final alerts = ref.watch(alertsProvider(place)).value ?? const <WeatherAlert>[];
    final order = ref.watch(settingsProvider.select((s) => s.moduleOrder));
    final media = MediaQuery.of(context);
    final topInset = media.padding.top + S.topBar;

    return Stack(
      fit: StackFit.expand,
      children: [
        _Background(photo: photo, forecast: forecast.value, blur: _blur, scrollY: _scrollY, pager: widget.pager, index: widget.index),
        switch (forecast) {
          // The list scrolls under the top bar but is clipped at its bottom
          // edge, as in the original.
          AsyncValue(:final value?) => Padding(
              padding: EdgeInsets.only(top: topInset),
              child: ClipRect(
                child: RefreshIndicator(
                  onRefresh: () => refreshPlace(ref, place),
                  child: _content(context, value, photo, alerts, status == LocationStatus.reduced, order,
                      media.size.height - topInset, 0),
                ),
              ),
            ),
          AsyncValue(:final error?) => _Message(
              text: l10n.loadError,
              detail: '$error',
              onRetry: () => refreshPlace(ref, place),
            ),
          _ => const Center(child: CircularProgressIndicator(color: Colors.white)),
        },
      ],
    );
  }

  Widget _content(BuildContext context, Forecast f, BackgroundPhoto? photo, List<WeatherAlert> alerts,
      bool lowAccuracy, List<ModuleId> order, double screenH, double topInset) {
    // Bars between the header and the forecast: alerts, then the
    // low-accuracy notice.
    final bars = (alerts.isEmpty ? 0 : 1) + (lowAccuracy ? 1 : 0);
    Widget module(ModuleId id) => switch (id) {
          ModuleId.windPressure => WindPressureCard(forecast: f),
          ModuleId.precipitation => PrecipitationCard(forecast: f),
          ModuleId.details => DetailsCard(forecast: f),
          ModuleId.map => MapCard(place: widget.place),
          ModuleId.sunMoon => SunMoonCard(forecast: f, placeId: widget.place.id),
        };

    return ReorderableListView.builder(
      scrollController: _scroll,
      physics: const AlwaysScrollableScrollPhysics(),
      buildDefaultDragHandles: false,
      proxyDecorator: (child, _, _) => Material(type: MaterialType.transparency, child: child),
      header: Column(
        children: [
          SizedBox(
            height: screenH - bars * 44,
            child: _Header(forecast: f, photo: photo, topInset: topInset),
          ),
          if (alerts.isNotEmpty)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 200),
              builder: (_, v, child) => Opacity(opacity: v, child: child),
              child: _AlertBanner(alerts: alerts, place: widget.place),
            ),
          if (lowAccuracy) const _LowAccuracyBanner(),
          ForecastCard(forecast: f),
        ],
      ),
      footer: const _Footer(),
      itemCount: order.length,
      itemBuilder: (context, i) => ReorderableDelayedDragStartListener(
        key: ValueKey(order[i]),
        index: i,
        child: module(order[i]),
      ),
      onReorderItem: (from, to) {
        final list = [...order];
        list.insert(to, list.removeAt(from));
        ref.read(settingsProvider.notifier).update((s) => s.copyWith(moduleOrder: list));
      },
    );
  }
}

/// Photo with a blurred copy cross-fading in while scrolling; gradient
/// placeholder until the photo arrives. A new photo (e.g. after a refresh)
/// is loaded first and then cross-faded in over a second, as in the original.
class _Background extends StatefulWidget {
  const _Background(
      {required this.photo,
      required this.forecast,
      required this.blur,
      required this.scrollY,
      required this.pager,
      required this.index});
  final BackgroundPhoto? photo;
  final Forecast? forecast;
  final ValueNotifier<double> blur;
  final ValueNotifier<double> scrollY;
  final PageController? pager;
  final int index;

  @override
  State<_Background> createState() => _BackgroundState();
}

/// Share of the swipe distance the photo moves against the page.
const _parallax = 0.5;

/// Share of the vertical scroll the photo rises by, and its limit (dp).
const _drift = 0.15, _driftMax = 60.0;

class _BackgroundState extends State<_Background> {
  String? _shown;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _load();
  }

  @override
  void didUpdateWidget(_Background old) {
    super.didUpdateWidget(old);
    if (old.photo?.url != widget.photo?.url) _load();
  }

  Future<void> _load() async {
    final url = widget.photo?.url;
    if (url == null || url == _shown) return;
    try {
      await precacheImage(CachedNetworkImageProvider(url), context);
    } catch (_) {
      return; // keep the current photo
    }
    if (mounted && widget.photo?.url == url) setState(() => _shown = url);
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.forecast;
    final night = f != null && !f.current.isDay;
    final placeholder = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: night
              ? const [Color(0xFF0B1630), Color(0xFF26324A)]
              : const [Color(0xFF2F6DC4), Color(0xFF34527E)],
        ),
      ),
    );
    final url = _shown;
    Widget img() => url == null
        ? placeholder
        : Image(
            key: ValueKey(url),
            image: CachedNetworkImageProvider(url),
            fit: BoxFit.cover,
            gaplessPlayback: true,
            errorBuilder: (_, _, _) => placeholder,
          );
    Widget fade(Widget child) => AnimatedSwitcher(
          duration: const Duration(milliseconds: 1000),
          layoutBuilder: (current, previous) =>
              Stack(fit: StackFit.expand, children: [...previous, ?current]),
          child: KeyedSubtree(key: ValueKey(url), child: child),
        );
    final layers = Stack(
      fit: StackFit.expand,
      children: [
        fade(img()),
        // Slight darkening so white text stays readable on bright photos.
        const ColoredBox(color: Color(0x1F000000)),
        if (url != null)
          ValueListenableBuilder<double>(
            valueListenable: widget.blur,
            builder: (_, v, child) => v == 0 ? const SizedBox.shrink() : Opacity(opacity: v, child: child),
            child: ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18, tileMode: TileMode.clamp),
              child: Stack(fit: StackFit.expand, children: [img(), const ColoredBox(color: Color(0x33000000))]),
            ),
          ),
      ],
    );
    // Vertical drift: the photo rises by 15 % of the scroll, at most 60 dp. It is laid out
    // that much taller so no gap opens at the bottom.
    final drifting = ValueListenableBuilder<double>(
      valueListenable: widget.scrollY,
      builder: (_, y, child) => Transform.translate(
        offset: Offset(0, -(max(0.0, y) * _drift).clamp(0.0, _driftMax)),
        child: child,
      ),
      child: LayoutBuilder(
        builder: (_, box) => OverflowBox(
          alignment: Alignment.topCenter,
          minHeight: box.maxHeight + _driftMax,
          maxHeight: box.maxHeight + _driftMax,
          child: layers,
        ),
      ),
    );
    final pager = widget.pager;
    if (pager == null) return ClipRect(child: drifting);
    // Parallax: while the page slides by d,
    // its photo slides inside it by d/2 the other way, so the photo travels
    // at half the swipe speed. The visible part of the page stays covered.
    return ClipRect(
      child: AnimatedBuilder(
        animation: pager,
        builder: (context, child) {
          var dx = 0.0;
          if (pager.hasClients && pager.positions.length == 1 && pager.position.hasContentDimensions) {
            final page = pager.page ?? widget.index.toDouble();
            dx = (page - widget.index).clamp(-1.0, 1.0) * pager.position.viewportDimension * _parallax;
          }
          return Transform.translate(offset: Offset(dx, 0), child: child);
        },
        child: drifting,
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.forecast, required this.photo, required this.topInset});
  final Forecast forecast;
  final BackgroundPhoto? photo;
  final double topInset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final u = ref.watch(unitsProvider);
    final c = forecast.current;
    final t = forecast.today;
    final sh = S.textShadow;
    final nearTerm = NearTermGraph.stepsFor(forecast);
    return Padding(
      padding: EdgeInsets.fromLTRB(16, topInset, 16, 18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            label: c.condition.description(isDay: c.isDay),
            excludeSemantics: true,
            child: Row(
              children: [
                WeatherIcon(kind: c.condition.icon, isDay: c.isDay, size: 36),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(c.condition.description(isDay: c.isDay),
                      style: S.lg(shadow: true).copyWith(fontSize: 22)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Semantics(
            label: l10n.highLowLabel(u.deg(t.max), u.deg(t.min)),
            excludeSemantics: true,
            child: Row(
              children: [
                const _HiLoArrow(up: true),
                Text(' ${u.deg(t.max)}', style: S.lg(shadow: true).copyWith(fontSize: 22)),
                const SizedBox(width: 30),
                const _HiLoArrow(up: false),
                Text(' ${u.deg(t.min)}', style: S.lg(shadow: true).copyWith(fontSize: 22)),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                u.deg(c.temperature),
                semanticsLabel: l10n.temperatureLabel(u.deg(c.temperature)),
                style: TextStyle(
                  fontFamily: S.font,
                  fontSize: S.tempXl,
                  height: 1.05,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  letterSpacing: -4,
                  shadows: sh,
                ),
              ),
              const SizedBox(width: 12),
              // Next-two-hours precipitation graph (only when it's coming),
              // above the photo credit, as in the original layout.
              Expanded(
                child: SizedBox(
                  height: S.tempXl * 1.05,
                  child: Stack(
                    children: [
                      if (nearTerm != null)
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 8,
                          bottom: 40,
                          child: NearTermGraph(points: nearTerm),
                        ),
                      if (photo != null)
                        Positioned(
                          right: 0,
                          bottom: 10, // 18 minus the link's 8 dp tap padding
                          // Tapping the credit opens the photo's page.
                          child: _Link(
                            url: photo!.pageUrl,
                            label: l10n.openPhotoPage,
                            child: Text.rich(
                            TextSpan(children: [
                              TextSpan(text: l10n.photoCredit(_short(photo!.author))),
                              TextSpan(
                                text: photo!.source,
                                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                              ),
                            ]),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: S.md(color: S.flickrAttribution, shadow: true).copyWith(fontSize: 12),
                          ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (c.notableWindChill case final wc?) WindChillBadge(text: l10n.windChill(u.deg(wc))),
        ],
      ),
    );
  }

  static String _short(String s) => s.length > 22 ? '${s.substring(0, 21)}…' : s;
}

class _AlertBanner extends StatelessWidget {
  const _AlertBanner({required this.alerts, required this.place});
  final List<WeatherAlert> alerts;
  final Place place;

  @override
  Widget build(BuildContext context) {
    final a = alerts.first;
    final more = alerts.length > 1 ? ' (+${alerts.length - 1})' : '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(S.sideMargin, 0, S.sideMargin, S.moduleGap),
      child: Material(
        color: S.alertRed,
        borderRadius: BorderRadius.circular(2),
        child: InkWell(
          onTap: () => Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => AlertScreen(alerts: alerts, place: place),
          )),
          child: SizedBox(
            height: 40,
            child: Row(
              children: [
                const SizedBox(width: 10),
                const Icon(Icons.warning_amber_rounded, color: Colors.white, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text('${a.event}$more', style: S.md().copyWith(fontSize: 15), overflow: TextOverflow.ellipsis),
                ),
                const Icon(Icons.chevron_right, color: Colors.white),
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Mała dokładność lokalizacji": only the approximate location is
/// allowed. Tapping opens the app's settings, where precise location can be
/// switched on (the original opened the location settings).
class _LowAccuracyBanner extends ConsumerWidget {
  const _LowAccuracyBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) => Padding(
        padding: const EdgeInsets.fromLTRB(S.sideMargin, 0, S.sideMargin, S.moduleGap),
        child: Material(
          color: const Color(0x99000000), // widget_warning_view_error_bg
          borderRadius: BorderRadius.circular(2),
          child: InkWell(
            onTap: () => ref.read(locationServiceProvider).openAppSettings(),
            child: SizedBox(
              height: 40,
              child: Row(
                children: [
                  const SizedBox(width: 10),
                  const Icon(Icons.location_searching, color: Colors.white, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(l10n.lowAccuracy,
                        style: S.md().copyWith(fontSize: 15), overflow: TextOverflow.ellipsis),
                  ),
                  const Icon(Icons.chevron_right, color: Colors.white),
                  const SizedBox(width: 6),
                ],
              ),
            ),
          ),
        ),
      );
}

/// Banner over the current-location page when the
/// location is off or not allowed, with "Usuń bieżącą lokalizację" below.
class _LocationBlocked extends ConsumerWidget {
  const _LocationBlocked({required this.status});
  final LocationStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final off = status == LocationStatus.serviceOff;
    final service = ref.read(locationServiceProvider);
    Widget action(String text, VoidCallback onTap) => InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Center(
                widthFactor: 1,
                child: Text(text, textAlign: TextAlign.center, style: S.lg(color: S.lowBlue)),
              ),
            ),
          ),
        );
    Widget box(Widget child) => Material(
          color: S.moduleBg,
          borderRadius: BorderRadius.circular(2),
          clipBehavior: Clip.antiAlias,
          child: child,
        );

    return Padding(
      padding: EdgeInsets.fromLTRB(
          S.sideMargin, MediaQuery.paddingOf(context).top + S.topBar, S.sideMargin, 15 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        children: [
          const Spacer(),
          box(Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 15, 14, 0),
                child: Text(
                  off
                      ? l10n.locationServicesOff
                      : l10n.locationRationale,
                  style: S.lg(),
                ),
              ),
              const SizedBox(height: 15),
              Center(
                child: action(off ? l10n.enableLocation : l10n.allow, () async {
                  if (off) {
                    // Picked up on return to the app (main screen's resume check).
                    await service.openLocationSettings();
                  } else {
                    await service.requestPermission();
                    await ref.read(currentPlaceProvider.notifier).relocate();
                  }
                }),
              ),
              const SizedBox(height: 15),
            ],
          ),
          ),
          const Spacer(),
          box(action(l10n.removeCurrentLocation,
              () => ref.read(settingsProvider.notifier).update((s) => s.copyWith(useCurrentLocation: false)))),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) => Padding(
        // 4/24 dp around the text, less the link's 8 dp tap padding.
        padding: EdgeInsets.fromLTRB(0, 0, 0, 16 + MediaQuery.paddingOf(context).bottom),
        child: Center(
          // Opens the data provider's site (AccuWeatherFooterView did the same).
          child: _Link(
            url: 'https://open-meteo.com/',
            label: l10n.openOpenMeteo,
            child: Text(l10n.poweredByOpenMeteo,
                style: S.md(color: const Color(0xFFF5F8FA), shadow: true).copyWith(fontSize: 12)),
          ),
        ),
      );
}

/// Opens [url] in the browser when tapped (a no-op wrapper without a URL).
/// The tap area is padded to a usable size without moving the text.
class _Link extends StatelessWidget {
  const _Link({required this.url, required this.label, required this.child});
  final String? url;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final u = url == null ? null : Uri.tryParse(url!);
    if (u == null || !u.hasScheme) return child;
    return Semantics(
      link: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => launchUrl(u, mode: LaunchMode.externalApplication),
        child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: child),
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, required this.onRetry, this.detail});
  final String text;
  final String? detail;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SadCloud(),
              const SizedBox(height: 16),
              Text(text, textAlign: TextAlign.center, style: S.lg(shadow: true)),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: onRetry,
                style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)),
                child: Text(l10n.retry),
              ),
            ],
          ),
        ),
      );
}

/// Arrow with a bar (⤒ / ⤓) used next to the day's high and low.
class _HiLoArrow extends StatelessWidget {
  const _HiLoArrow({required this.up});
  final bool up;

  @override
  Widget build(BuildContext context) =>
      SizedBox(width: 14, height: 22, child: CustomPaint(painter: _HiLoArrowPainter(up)));
}

class _HiLoArrowPainter extends CustomPainter {
  _HiLoArrowPainter(this.up);
  final bool up;

  @override
  void paint(Canvas canvas, Size size) {
    void draw(Paint p, Offset o) {
      final w = size.width, h = size.height;
      final barY = up ? 2.0 : h - 2;
      final tipY = up ? 5.0 : h - 5;
      final tailY = up ? h - 1 : 1.0;
      canvas.drawLine(Offset(2, barY) + o, Offset(w - 2, barY) + o, p);
      canvas.drawLine(Offset(w / 2, tipY) + o, Offset(w / 2, tailY) + o, p);
      final d = up ? 5.0 : -5.0;
      canvas.drawLine(Offset(w / 2, tipY) + o, Offset(w / 2 - 4, tipY + d) + o, p);
      canvas.drawLine(Offset(w / 2, tipY) + o, Offset(w / 2 + 4, tipY + d) + o, p);
    }

    Paint paint(Color c) => Paint()
      ..color = c
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    draw(paint(const Color(0x99000000)), const Offset(1, 1));
    draw(paint(Colors.white), Offset.zero);
  }

  @override
  bool shouldRepaint(_HiLoArrowPainter old) => old.up != up;
}
