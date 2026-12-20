import 'dart:convert';

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/location.dart';
import '../providers/providers.dart';
import '../screens/map_screen.dart';
import '../style.dart';
import '../widgets/module_card.dart';
import '../../l10n/l10n.dart';

/// Latest RainViewer radar frame path (free, no key), refreshed with the app.
final radarPathProvider = FutureProvider<String?>((ref) async {
  try {
    final res = await ref
        .read(httpClientProvider)
        .get(Uri.parse('https://api.rainviewer.com/public/weather-maps.json'))
        .timeout(const Duration(seconds: 15));
    final j = jsonDecode(res.body) as Map<String, dynamic>;
    final past = ((j['radar'] as Map?)?['past'] as List?) ?? const [];
    if (past.isEmpty) return null;
    return '${j['host']}${(past.last as Map)['path']}';
  } catch (_) {
    return null;
  }
});

/// "Mapa": a 192dp static map of the area with the current precipitation
/// radar on top (OpenStreetMap + RainViewer instead of Google Maps). Tap
/// for the full-screen map.
class MapCard extends ConsumerWidget {
  const MapCard({super.key, required this.place});
  final Place place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final radar = ref.watch(radarPathProvider).value;
    return ModuleCard(
      title: l10n.map,
      titleSemantics: l10n.mapHeading,
      child: Semantics(
        button: true,
        label: l10n.openFullMap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => MapScreen(place: place))),
          child: SizedBox(
            height: 192,
            child: Stack(
              children: [
                Container(color: const Color(0xFF808080)),
                IgnorePointer(
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: LatLng(place.latitude, place.longitude),
                      initialZoom: 7,
                      interactionOptions: const InteractionOptions(flags: InteractiveFlag.none),
                    ),
                    children: [
                      TileLayer(
                        urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'pl.piekielko.pogoda',
                        maxZoom: 12,
                      ),
                      if (radar != null)
                        Opacity(
                          opacity: 0.7,
                          child: TileLayer(
                            urlTemplate: '$radar/256/{z}/{x}/{y}/2/1_1.png',
                            userAgentPackageName: 'pl.piekielko.pogoda',
                            maxNativeZoom: 7,
                          ),
                        ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(place.latitude, place.longitude),
                            width: 14,
                            height: 14,
                            child: Container(
                              decoration: BoxDecoration(
                                color: S.toggleBlue,
                                shape: BoxShape.circle,
                                border: Border.all(color: Colors.white, width: 2),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 4,
                  bottom: 2,
                  child: Text(
                    '© OpenStreetMap, RainViewer',
                    style: S
                        .md(color: const Color(0xFF333333))
                        .copyWith(fontSize: 9, shadows: const [Shadow(color: Color(0xAAFFFFFF), blurRadius: 2)]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
