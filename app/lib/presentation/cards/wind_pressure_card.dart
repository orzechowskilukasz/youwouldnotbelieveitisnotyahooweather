import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/units.dart';
import '../../domain/weather.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/first_visible.dart';
import '../widgets/lines.dart';
import '../widgets/module_card.dart';
import '../../l10n/l10n.dart';

/// "Wiatr i ciśnienie": two spinning wind turbines (speed follows the wind)
/// and the barometer with its trend arrows.
class WindPressureCard extends ConsumerWidget {
  const WindPressureCard({super.key, required this.forecast});
  final Forecast forecast;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final u = ref.watch(unitsProvider);
    final c = forecast.current;
    return ModuleCard(
      title: l10n.windPressure,
      child: Semantics(
        label:
            '${l10n.windLabel(u.speed(c.windSpeed), u.speedUnit, compass(c.windDirection))} '
            '${l10n.pressureLabel(u.pressureValue(c.pressure), u.pressureUnit)}',
        excludeSemantics: true,
        child: SizedBox(
          height: 106,
          child: _WindView(
            windKmh: c.windSpeed,
            speedText: '${u.speed(c.windSpeed)}',
            unitDirText: ' ${u.speedUnit} ${compass(c.windDirection)}',
            pressureText: u.pressureValue(c.pressure),
            pressureUnit: ' ${u.pressureUnit}',
            pressureHpa: c.pressure,
            trend: forecast.pressureTrend(),
          ),
        ),
      ),
    );
  }
}

class _WindView extends StatefulWidget {
  const _WindView({
    required this.windKmh,
    required this.speedText,
    required this.unitDirText,
    required this.pressureText,
    required this.pressureUnit,
    required this.pressureHpa,
    required this.trend,
  });

  final double windKmh;
  final String speedText, unitDirText, pressureText, pressureUnit;
  final double pressureHpa;
  final PressureTrend trend;

  @override
  State<_WindView> createState() => _WindViewState();
}

class _WindViewState extends State<_WindView> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;

  /// Rotor angle in degrees. Three blades look the same every 120°, so
  /// wrapping there keeps the angle small without any visible jump.
  final _rotation = ValueNotifier<double>(0);

  /// Pressure label offset (px) while it slides to its place.
  final _pressureShift = ValueNotifier<double>(0);

  /// Speed actually used for the rotors; eases towards the real wind so
  /// the turbines spin up on start and change speed smoothly on refresh.
  double _speed = 0;
  Duration _last = Duration.zero;
  Duration? _slideStart;

  static const _slideFrom = 20.0; // two barometer ticks
  static const _slideTime = Duration(milliseconds: 900);

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick)..start();
  }

  void _tick(Duration elapsed) {
    final ms = (elapsed - _last).inMicroseconds / 1000.0;
    _last = elapsed;
    if (ms <= 0 || ms > 250) return; // first frame or after a pause
    final target = max(0.0, widget.windKmh);
    // ~1.2 s time constant.
    _speed += (target - _speed) * (1 - exp(-ms / 1200));
    // degrees += sqrt(wind in mph) * ms / 20: ~120°/s (20 rpm) at 5 mph.
    _rotation.value = (_rotation.value + sqrt(_speed / 1.609344) * ms / 20) % 120;
    final start = _slideStart;
    if (start != null) {
      final t = ((elapsed - start).inMicroseconds / _slideTime.inMicroseconds).clamp(0.0, 1.0);
      _pressureShift.value = _slideFrom * (1 - t);
      if (t >= 1) _slideStart = null;
    }
  }

  /// When pressure is changing (either way), the level line and its
  /// reading start two scale steps lower and rise steadily into place.
  void _startPressureSlide() {
    if (widget.trend == PressureTrend.steady) return;
    _slideStart = _last;
    _pressureShift.value = _slideFrom;
  }

  @override
  void dispose() {
    _ticker.dispose();
    _rotation.dispose();
    _pressureShift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FirstVisible(onVisible: _startPressureSlide, child: _layout());
  }

  Widget _layout() {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth, h = c.maxHeight;
        // Pressure label height follows the value (higher pressure = higher).
        final t = ((widget.pressureHpa - 970) / 80).clamp(0.0, 1.0);
        final pressureY = h * (0.78 - 0.5 * t);
        return Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(child: CustomPaint(painter: _TurbinesPainter(_rotation, _pressureShift, pressureY))),
            ),
            Positioned(
              left: w * 0.32,
              top: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.wind, style: S.md()),
                  const SizedBox(height: 2),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: widget.speedText, style: S.lg()),
                        TextSpan(text: widget.unitDirText, style: S.md()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 22,
              top: pressureY - 34,
              child: ValueListenableBuilder<double>(
                valueListenable: _pressureShift,
                builder: (_, dy, child) => Transform.translate(offset: Offset(0, dy), child: child),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.trend != PressureTrend.steady)
                          Padding(
                            padding: const EdgeInsets.only(right: 2),
                            child: Text(
                              widget.trend == PressureTrend.rising ? '↑↑' : '↓↓',
                              style: S.md().copyWith(fontSize: 10, letterSpacing: -2),
                            ),
                          ),
                        Text(l10n.pressure, style: S.md()),
                      ],
                    ),
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: widget.pressureText, style: S.lg()),
                          TextSpan(text: widget.pressureUnit, style: S.md()),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TurbinesPainter extends CustomPainter {
  _TurbinesPainter(this.rotation, this.shift, this.pressureY) : super(repaint: Listenable.merge([rotation, shift]));
  final ValueNotifier<double> shift;

  final ValueNotifier<double> rotation;
  final double pressureY;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    // Barometer scale: short ticks along the right edge, dashed level line.
    final tick = Paint()
      ..color = const Color(0x3FFFFFFF)
      ..strokeWidth = 2;
    for (var y = 4.0; y < h; y += 8) {
      canvas.drawLine(Offset(size.width - 5, y), Offset(size.width, y), tick);
    }
    final dash = Paint()
      ..color = const Color(0x3FFFFFFF)
      ..strokeWidth = 1;
    final ly = pressureY + 4 + shift.value;
    drawDashedLine(canvas, Offset(size.width * 0.55, ly), Offset(size.width - 8, ly), dash);

    // Both rotors share one angle (the small one is
    // just drawn a little turned so they don't look in lockstep).
    final r = rotation.value * pi / 180;
    _turbine(canvas, Offset(size.width * 0.12, h * 0.30), h - 2, h * 0.36, r);
    _turbine(canvas, Offset(size.width * 0.235, h * 0.48), h - 2, h * 0.25, r + 0.7);
  }

  void _turbine(Canvas c, Offset hub, double groundY, double blade, double angle) {
    final shade = Paint()
      ..color = const Color(0x66000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    // Tapered tower (outline).
    final top = blade * 0.05, bottom = blade * 0.10;
    final tower = Path()
      ..moveTo(hub.dx - top, hub.dy + 4)
      ..lineTo(hub.dx - bottom, groundY)
      ..lineTo(hub.dx + bottom, groundY)
      ..lineTo(hub.dx + top, hub.dy + 4);
    c.drawPath(tower.shift(const Offset(0.8, 0.8)), shade);
    c.drawPath(tower..close(), Paint()..color = Colors.white);
    // Three blades.
    for (var i = 0; i < 3; i++) {
      final a = angle + i * 2 * pi / 3;
      final dir = Offset(cos(a), sin(a));
      final normal = Offset(-dir.dy, dir.dx);
      final tip = hub + dir * blade;
      final bladePath = Path()
        ..moveTo(hub.dx + normal.dx * 1.5, hub.dy + normal.dy * 1.5)
        ..quadraticBezierTo(
          hub.dx + dir.dx * blade * 0.3 + normal.dx * blade * 0.07,
          hub.dy + dir.dy * blade * 0.3 + normal.dy * blade * 0.07,
          tip.dx,
          tip.dy,
        )
        ..lineTo(hub.dx - normal.dx * 1.5, hub.dy - normal.dy * 1.5)
        ..close();
      c.drawPath(bladePath, Paint()..color = Colors.white);
    }
    // Hub: a small disc covering the joint of the blades and the tower.
    {
      final r = max(3.75, blade * 0.1125);
      c.drawCircle(hub + const Offset(0.8, 0.8), r, Paint()..color = const Color(0x55000000));
      c.drawCircle(hub, r, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(_TurbinesPainter old) => old.pressureY != pressureY;
}
