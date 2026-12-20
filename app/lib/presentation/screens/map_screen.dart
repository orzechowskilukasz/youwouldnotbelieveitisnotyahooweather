import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart' hide Path;
import 'package:material_ui/material_ui.dart';

import '../../domain/location.dart';
import '../cards/map_card.dart';
import '../style.dart';
import '../../l10n/l10n.dart';

enum MapLayer { satellite, radar }

/// Above this zoom the overlays and controls slide away (the weather
/// layers are too coarse to be useful any closer).
const mapOverlayMaxZoom = 10.0;

/// Rain rate (mm/h) to radar reflectivity (dBZ), Marshall–Palmer Z = 200·R^1.6.
double dbzForRain(double mmPerHour) => 10 * log(200 * pow(mmPerHour, 1.6)) / ln10;

/// RainViewer "Universal Blue" (colour scheme 2) rain colours by dBZ.
const radarScale = <(double, Color)>[
  (10, Color(0x96CEC087)),
  (15, Color(0xFF88DDEE)),
  (20, Color(0xFF00A3E0)),
  (25, Color(0xFF0077AA)),
  (30, Color(0xFF005588)),
  (35, Color(0xFFFFEE00)),
  (40, Color(0xFFFFAA00)),
  (45, Color(0xFFFF4400)),
  (50, Color(0xFFC10000)),
];

/// Full-screen map from the "Mapa" module: zoom 7 around the place, a close button, the
/// Satelita / Radar switch bottom left with the layer's name above it, and
/// the radar legend at the right edge. Drawn anew (OpenStreetMap,
/// RainViewer radar, EUMETSAT infrared clouds), no Google or Yahoo assets.
class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key, required this.place});
  final Place place;

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  MapLayer _layer = MapLayer.radar;
  bool _overlays = true;

  void _onEvent(MapEvent e) {
    final show = e.camera.zoom <= mapOverlayMaxZoom;
    if (show != _overlays) setState(() => _overlays = show);
  }

  @override
  Widget build(BuildContext context) {
    final radar = ref.watch(radarPathProvider).value;
    final pad = MediaQuery.paddingOf(context);
    final point = LatLng(widget.place.latitude, widget.place.longitude);
    const ua = 'pl.piekielko.pogoda';
    final hide = Duration(milliseconds: _overlays ? 250 : 200);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        backgroundColor: const Color(0xFFDDDDDD),
        body: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: point,
                initialZoom: 7,
                minZoom: 3,
                maxZoom: 16,
                onMapEvent: _onEvent,
                interactionOptions: const InteractionOptions(flags: InteractiveFlag.all & ~InteractiveFlag.rotate),
              ),
              children: [
                TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', userAgentPackageName: ua, maxNativeZoom: 19),
                if (_overlays && _layer == MapLayer.satellite)
                  Opacity(
                    opacity: 0.65,
                    child: TileLayer(
                      userAgentPackageName: ua,
                      wmsOptions: WMSTileLayerOptions(
                        baseUrl: 'https://view.eumetsat.int/geoserver/ows?',
                        layers: const ['mumi:worldcloudmap_ir108'],
                        format: 'image/png',
                      ),
                    ),
                  ),
                if (_overlays && _layer == MapLayer.radar && radar != null)
                  Opacity(
                    opacity: 0.7,
                    child: TileLayer(
                      urlTemplate: '$radar/256/{z}/{x}/{y}/2/1_1.png',
                      userAgentPackageName: ua,
                      maxNativeZoom: 7,
                    ),
                  ),
                MarkerLayer(markers: [
                  Marker(point: point, width: 30, height: 40, alignment: Alignment.topCenter, child: const _Pin()),
                ]),
              ],
            ),
            // Close (close_wh_35 with its 24/12 dp padding).
            Positioned(
              top: pad.top,
              right: 0,
              child: Semantics(
                button: true,
                label: l10n.close,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.of(context).pop(),
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(12, 24, 24, 12),
                    child: CustomPaint(size: Size.square(35), painter: _ClosePainter()),
                  ),
                ),
              ),
            ),
            // Layer name and switch, bottom left.
            AnimatedPositioned(
              duration: hide,
              curve: Curves.easeOut,
              left: _overlays ? 0 : -140,
              bottom: 30 + pad.bottom,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(_layer == MapLayer.radar ? l10n.radar : l10n.satellite,
                        style: S.lg(w: FontWeight.w700, shadow: true)),
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 8),
                      _LayerButton(
                        label: l10n.satellite,
                        selected: _layer == MapLayer.satellite,
                        icon: const _SatelliteGlyph(),
                        onTap: () => setState(() => _layer = MapLayer.satellite),
                      ),
                      const SizedBox(width: 2),
                      _LayerButton(
                        label: l10n.radar,
                        selected: _layer == MapLayer.radar,
                        icon: const _RadarGlyph(),
                        onTap: () => setState(() => _layer = MapLayer.radar),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Radar legend, centred on the right edge.
            AnimatedPositioned(
              duration: hide,
              curve: Curves.easeOut,
              right: _overlays && _layer == MapLayer.radar ? 6 : -80,
              top: 0,
              bottom: 0,
              child: const Center(child: RadarLegend()),
            ),
            Positioned(
              right: 6,
              bottom: 4 + pad.bottom,
              child: Text('© OpenStreetMap, RainViewer, EUMETSAT',
                  style: S.md(color: const Color(0xFF333333)).copyWith(fontSize: 10, shadows: const [
                    Shadow(color: Color(0xCCFFFFFF), blurRadius: 2),
                  ])),
            ),
          ],
        ),
      ),
    );
  }
}

/// 48 dp square switch button: dark grey, lighter when selected.
class _LayerButton extends StatelessWidget {
  const _LayerButton({required this.label, required this.selected, required this.icon, required this.onTap});
  final String label;
  final bool selected;
  final Widget icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? const Color(0xE6707070) : const Color(0xCC303030),
              borderRadius: BorderRadius.circular(2),
              border: selected ? Border.all(color: Colors.white, width: 1.5) : null,
            ),
            child: Opacity(opacity: selected ? 1 : 0.75, child: icon),
          ),
        ),
      );
}

/// Colour of the radar scale at [dbz] (linear between the scheme's steps).
Color radarColorAt(double dbz) {
  if (dbz <= radarScale.first.$1) return radarScale.first.$2;
  for (var i = 1; i < radarScale.length; i++) {
    final (d1, c1) = radarScale[i];
    if (dbz <= d1) {
      final (d0, c0) = radarScale[i - 1];
      return Color.lerp(c0, c1, (dbz - d0) / (d1 - d0))!;
    }
  }
  return radarScale.last.$2;
}

/// Radar legend: a vertical colour bar with evenly spaced
/// marks 1, 3, 6, 9, 12 (mm/h, highest on top), each band in the colour the
/// radar uses for that rain rate.
class RadarLegend extends StatelessWidget {
  const RadarLegend({super.key});

  static const marks = [1.0, 3.0, 6.0, 9.0, 12.0];
  static const step = 30.0;

  @override
  Widget build(BuildContext context) {
    final label = S.md(shadow: true).copyWith(fontSize: 12, fontWeight: FontWeight.w600);
    final colors = [for (final m in marks.reversed) radarColorAt(dbzForRain(m)).withAlpha(255)];
    return Semantics(
      label: l10n.radarScale,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 6, 6, 8),
        decoration: BoxDecoration(color: const Color(0x99000000), borderRadius: BorderRadius.circular(3)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('mm/h', style: label.copyWith(fontSize: 10)),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final m in marks.reversed)
                      SizedBox(height: step, child: Center(child: Text(m.toStringAsFixed(0), style: label))),
                  ],
                ),
                const SizedBox(width: 5),
                Container(
                  width: 10,
                  height: step * marks.length,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(2),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: colors,
                      stops: [for (var i = 0; i < marks.length; i++) (i + 0.5) / marks.length],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin();

  @override
  Widget build(BuildContext context) => const CustomPaint(painter: _PinPainter());
}

class _PinPainter extends CustomPainter {
  const _PinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final r = w / 2 - 2;
    final c = Offset(w / 2, r + 2);
    final path = Path()
      ..moveTo(w / 2, h)
      ..lineTo(c.dx - r * 0.75, c.dy + r * 0.66)
      ..arcTo(Rect.fromCircle(center: c, radius: r), pi * 0.77, pi * 1.46, false)
      ..close();
    canvas.drawShadow(path, Colors.black, 2, false);
    canvas.drawPath(path, Paint()..color = S.toggleBlue);
    canvas.drawPath(
        path,
        Paint()
          ..color = Colors.white
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5);
    canvas.drawCircle(c, r * 0.38, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_PinPainter old) => false;
}

/// A thin white ✕ in a ring, with a soft shadow for light map tiles.
class _ClosePainter extends CustomPainter {
  const _ClosePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 - 1.5;
    void draw(Paint p) {
      canvas.drawCircle(c, r, p);
      final d = r * 0.42;
      canvas.drawLine(c + Offset(-d, -d), c + Offset(d, d), p);
      canvas.drawLine(c + Offset(d, -d), c + Offset(-d, d), p);
    }

    canvas.drawCircle(c, r, Paint()..color = const Color(0x55000000));
    draw(Paint()
      ..color = const Color(0x66000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5));
    draw(Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(_ClosePainter old) => false;
}

class _SatelliteGlyph extends StatelessWidget {
  const _SatelliteGlyph();

  @override
  Widget build(BuildContext context) => const CustomPaint(size: Size.square(26), painter: _SatellitePainter());
}

class _SatellitePainter extends CustomPainter {
  const _SatellitePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeJoin = StrokeJoin.round;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(-pi / 4);
    // Body and two solar panels.
    canvas.drawRect(const Rect.fromLTWH(-3, -4, 6, 8), p);
    canvas.drawRect(const Rect.fromLTWH(-12, -3, 7, 6), p);
    canvas.drawRect(const Rect.fromLTWH(5, -3, 7, 6), p);
    canvas.drawLine(const Offset(-5, 0), const Offset(-3, 0), p);
    canvas.drawLine(const Offset(3, 0), const Offset(5, 0), p);
    canvas.drawLine(const Offset(-8.5, -3), const Offset(-8.5, 3), p..strokeWidth = 1);
    canvas.drawLine(const Offset(8.5, -3), const Offset(8.5, 3), p);
    // Dish.
    canvas.drawLine(const Offset(0, 4), const Offset(0, 7), p..strokeWidth = 1.6);
    canvas.drawArc(Rect.fromCenter(center: const Offset(0, 9), width: 8, height: 5), 0, pi, false, p);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_SatellitePainter old) => false;
}

class _RadarGlyph extends StatelessWidget {
  const _RadarGlyph();

  @override
  Widget build(BuildContext context) => const CustomPaint(size: Size.square(26), painter: _RadarPainter());
}

class _RadarPainter extends CustomPainter {
  const _RadarPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    // Antenna in the lower left, waves spreading to the upper right.
    final o = Offset(size.width * 0.25, size.height * 0.75);
    canvas.drawCircle(o, 2, p..style = PaintingStyle.fill);
    p.style = PaintingStyle.stroke;
    for (final r in [7.0, 12.0, 17.0]) {
      canvas.drawArc(Rect.fromCircle(center: o, radius: r), -pi / 2 + 0.15, pi / 2 - 0.3, false, p);
    }
  }

  @override
  bool shouldRepaint(_RadarPainter old) => false;
}
