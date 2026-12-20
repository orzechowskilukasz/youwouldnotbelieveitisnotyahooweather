import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/location.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/lines.dart';
import 'search_screen.dart';
import 'util_scaffold.dart';
import '../../l10n/l10n.dart';

/// Opens the city search and adds the chosen place. Returns the place.
Future<Place?> addCityFlow(BuildContext context, WidgetRef ref) async {
  final p = await Navigator.of(context).push<Place>(MaterialPageRoute(builder: (_) => const SearchScreen()));
  if (p == null) return null;
  await ref.read(savedPlacesProvider.notifier).add(p);
  return p;
}

class EditLocationsScreen extends ConsumerWidget {
  const EditLocationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final places = ref.watch(savedPlacesProvider);
    final useCurrent = ref.watch(settingsProvider.select((s) => s.useCurrentLocation));
    return UtilScaffold(
      title: l10n.editLocations,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                UtilRow(
                  onTap: () => addCityFlow(context, ref),
                  child: Row(children: [
                    const Icon(Icons.add, color: Colors.white, size: 28),
                    const SizedBox(width: 16),
                    Text(l10n.addCity, style: S.lg()),
                  ]),
                ),
                UtilRow(
                  child: Row(children: [
                    const Icon(Icons.location_on, color: Color(0xFFAAAAAA), size: 20),
                    const SizedBox(width: 20),
                    Expanded(child: Text(l10n.currentLocation, style: S.lg())),
                    _OnOff(
                      on: useCurrent,
                      onTap: () => ref
                          .read(settingsProvider.notifier)
                          .update((s) => s.copyWith(useCurrentLocation: !s.useCurrentLocation)),
                    ),
                  ]),
                ),
                Container(
                  color: const Color(0xFF1E1E1F),
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(l10n.myLocations, style: S.md(color: const Color(0xFFAAAAAA), w: FontWeight.w600).copyWith(fontSize: 12)),
                ),
              ],
            ),
          ),
          SliverReorderableList(
            itemCount: places.length,
            onReorderItem: (a, b) => ref.read(savedPlacesProvider.notifier).reorder(a, b),
            proxyDecorator: (child, _, _) => Material(color: S.utilBar, child: child),
            itemBuilder: (_, i) {
              final p = places[i];
              return ReorderableDelayedDragStartListener(
                key: ValueKey(p.id),
                index: i,
                child: Material(
                  color: Colors.transparent,
                  child: UtilRow(
                    height: 46,
                    child: Row(children: [
                      Semantics(
                        button: true,
                        label: l10n.deleteLocation(p.name),
                        child: GestureDetector(
                          onTap: () => ref.read(savedPlacesProvider.notifier).remove(p),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: const BoxDecoration(color: Color(0xFF4A4A4A), shape: BoxShape.circle),
                            child: const Icon(Icons.close, size: 15, color: Color(0xFF9A9A9A)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(p.name, style: S.lg())),
                      ReorderableDragStartListener(index: i, child: const Grip()),
                    ]),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _OnOff extends StatelessWidget {
  const _OnOff({required this.on, required this.onTap});
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        toggled: on,
        button: true,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 56,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: on ? S.toggleBlue : const Color(0xFF6B6B6B), borderRadius: BorderRadius.circular(2)),
            child: Text(on ? l10n.on : l10n.off, style: S.md().copyWith(fontSize: 14)),
          ),
        ),
      );
}
