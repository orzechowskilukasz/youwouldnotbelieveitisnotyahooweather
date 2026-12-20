import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/background_refresh.dart';
import '../../core/units.dart';
import '../../domain/location.dart';
import '../providers/providers.dart';
import '../style.dart';
import 'edit_locations_screen.dart';
import 'location_page.dart';
import 'settings_screen.dart';
import '../../l10n/l10n.dart';

/// Ticks every 30 s so the local clock in the top bar stays current.
final clockProvider = StreamProvider<DateTime>((ref) async* {
  yield DateTime.now();
  yield* Stream.periodic(const Duration(seconds: 30), (_) => DateTime.now());
});

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  final _pager = PageController();
  final _scaffold = GlobalKey<ScaffoldState>();
  late final ForegroundRefresher _refresher = ForegroundRefresher(onRefresh: _autoRefresh);

  @override
  void initState() {
    super.initState();
    _refresher; // starts the hourly timer and the on-resume check
  }

  @override
  void dispose() {
    _refresher.dispose();
    _pager.dispose();
    super.dispose();
  }

  /// Hourly and on return to the app: picks up what the background task
  /// stored meanwhile, then reloads every page whose data is over 15 min old
  /// (the forecast provider downloads only stale data).
  Future<void> _autoRefresh() async {
    await ref.read(sharedPrefsProvider).reload();
    if (!mounted) return;
    // Back from the system settings after "Zezwól" / "Włącz lokalizację" /
    // the low-accuracy bar: look again.
    if (ref.read(settingsProvider).useCurrentLocation && ref.read(locationStatusProvider) != LocationStatus.ok) {
      await ref.read(currentPlaceProvider.notifier).relocate();
      if (!mounted) return;
    }
    final repo = ref.read(weatherRepositoryProvider);
    for (final p in ref.read(pagesProvider)) {
      final cached = repo.cached(p);
      if (cached == null || !repo.isFresh(cached)) ref.invalidate(alertsProvider(p));
      ref.invalidate(forecastProvider(p));
    }
  }

  void _goTo(int i, [int tries = 30]) {
    ref.read(pageIndexProvider.notifier).set(i);
    if (!_pager.hasClients) return;
    // Right after a city is added the pager may not have laid out the new
    // page yet; jumping then gets clamped and onPageChanged reports the old
    // last page, leaving the title one city behind. Wait for the extent.
    final pos = _pager.position;
    final ready = pos.hasContentDimensions && pos.maxScrollExtent >= i * pos.viewportDimension - 0.5;
    if (!ready && tries > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _goTo(i, tries - 1);
      });
      WidgetsBinding.instance.scheduleFrame();
      return;
    }
    _pager.jumpToPage(i);
  }

  Future<void> _addCity() async {
    final p = await addCityFlow(context, ref);
    if (p == null || !mounted) return;
    final i = ref.read(pagesProvider).indexWhere((e) => e.id == p.id);
    if (i >= 0) WidgetsBinding.instance.addPostFrameCallback((_) => _goTo(i));
  }

  @override
  Widget build(BuildContext context) {
    final pages = ref.watch(pagesProvider);
    final current = ref.watch(currentPlaceProvider);
    final index = ref.watch(pageIndexProvider).clamp(0, pages.isEmpty ? 0 : pages.length - 1);
    final place = pages.isEmpty ? null : pages[index];

    return Scaffold(
      key: _scaffold,
      backgroundColor: const Color(0xFF34527E),
      drawer: _Menu(onSelect: _goTo, onAdd: _addCity),
      body: Stack(
        children: [
          if (pages.isEmpty)
            _Empty(loading: current.isLoading, onAdd: _addCity)
          else
            PageView.builder(
              controller: _pager,
              itemCount: pages.length,
              onPageChanged: (i) => ref.read(pageIndexProvider.notifier).set(i),
              itemBuilder: (_, i) => LocationPage(key: ValueKey(pages[i].id), place: pages[i], pager: _pager, index: i),
            ),
          _TopBar(
            place: place,
            onMenu: () => _scaffold.currentState?.openDrawer(),
            onAdd: _addCity,
            pageCount: pages.length,
            index: index,
          ),
        ],
      ),
    );
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar({required this.place, required this.onMenu, required this.onAdd, required this.pageCount, required this.index});
  final Place? place;
  final VoidCallback onMenu, onAdd;
  final int pageCount, index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(clockProvider);
    // No forecast, name or time while the own location is off or not
    // allowed: the page shows the banner instead.
    final blocked = place != null &&
        place!.isCurrent &&
        (place == blockedCurrentPlace || locationBlocked(ref.watch(locationStatusProvider)));
    final f = place == null || blocked ? null : ref.watch(forecastProvider(place!)).value;
    final top = MediaQuery.paddingOf(context).top;
    final time = f == null ? '' : '${hhmm(f.localNow())} ${f.timezoneAbbreviation}';
    return Container(
      height: top + S.topBar + 12,
      padding: EdgeInsets.only(top: top),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0x44000000), Color(0x00000000)],
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            tooltip: l10n.menu,
            padding: const EdgeInsets.all(14),
            icon: const Icon(Icons.menu, color: Colors.white, size: 30, shadows: S.textShadow),
            onPressed: onMenu,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Column(
                children: [
                  Text(blocked ? l10n.currentLocation : place?.name ?? '',
                      style: S.lg(shadow: true).copyWith(fontSize: 22), maxLines: 1, overflow: TextOverflow.ellipsis),
                  Text(time, style: S.md(shadow: true).copyWith(fontSize: 14)),
                  if (pageCount > 1)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < pageCount; i++)
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: i == index ? Colors.white : const Color(0x66FFFFFF),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.addCity,
            padding: const EdgeInsets.all(14),
            icon: const Icon(Icons.add, color: Colors.white, size: 34, shadows: S.textShadow),
            onPressed: onAdd,
          ),
        ],
      ),
    );
  }
}

class _Menu extends ConsumerWidget {
  const _Menu({required this.onSelect, required this.onAdd});
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pages = ref.watch(pagesProvider);
    const menuBg = Color(0xFF1F1F1F);
    Widget item(IconData icon, String label, VoidCallback onTap, {Color iconColor = const Color(0xFFAAAAAA)}) => ListTile(
          leading: Icon(icon, color: iconColor, size: 22),
          horizontalTitleGap: 18,
          minTileHeight: 46,
          title: Text(label, style: S.md().copyWith(fontSize: 16)),
          onTap: onTap,
        );
    void close() => Navigator.of(context).pop();

    return Drawer(
      backgroundColor: menuBg,
      shape: const RoundedRectangleBorder(),
      width: MediaQuery.sizeOf(context).width * 0.76,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              height: 68,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFF55555A)))),
              child: Row(children: [
                const Icon(Icons.wb_cloudy_outlined, color: Color(0xFFAAAAAA), size: 34),
                const SizedBox(width: 16),
                Text('Pogoda', style: S.md(color: S.linkBlue).copyWith(fontSize: 16)),
              ]),
            ),
            const SizedBox(height: 6),
            item(Icons.add_location_alt, l10n.editLocations, () {
              close();
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EditLocationsScreen()));
            }, iconColor: const Color(0xFFF5B400)),
            for (var i = 0; i < pages.length; i++)
              item(Icons.location_on, pages[i].isCurrent ? l10n.currentLocation : pages[i].name, () {
                close();
                onSelect(i);
              }),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text(l10n.tools, style: S.md().copyWith(fontSize: 14)),
            ),
            item(Icons.settings, l10n.settings, () {
              close();
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
            }, iconColor: Colors.white),
            const SizedBox(height: 30),
            Center(child: Text('pogoda.piekielko.pl', style: S.lg(w: FontWeight.w700))),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty({required this.loading, required this.onAdd});
  final bool loading;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Center(
        child: loading
            ? const CircularProgressIndicator(color: Colors.white)
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.noLocations, style: S.lg(shadow: true)),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: onAdd,
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.white, side: const BorderSide(color: Colors.white)),
                    child: Text(l10n.addCity),
                  ),
                ],
              ),
      );
}
