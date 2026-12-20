import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../core/astronomy.dart';
import '../../core/units.dart';
import '../../domain/weather.dart';
import '../style.dart';
import '../widgets/first_visible.dart';
import '../widgets/module_card.dart';
import '../../l10n/l10n.dart';

/// "Słońce i Księżyc": moon phase and the sun's arc between sunrise and sunset.
/// The first time the card comes into view the sun travels along the arc
/// from sunrise to where it is now (once per place per app session).
class SunMoonCard extends StatefulWidget {
  const SunMoonCard({super.key, required this.forecast, required this.placeId});
  final Forecast forecast;
  final String placeId;

  /// Places whose sun animation already played (once per place).
  static final _seen = <String>{};

  @override
  State<SunMoonCard> createState() => _SunMoonCardState();
}

class _SunMoonCardState extends State<SunMoonCard> with SingleTickerProviderStateMixin {
  /// Position along the arc being shown, null = "where the sun really is".
  late final AnimationController _anim = AnimationController(vsync: this);
  bool _animating = false;

  /// A calm pace: 0.3 of the arc per second.
  static const _arcPerSecond = 0.3;

  double? get _target => SunArcPainter.fraction(widget.forecast.today, widget.forecast.localNow());

  void _start() {
    final t = _target;
    if (SunMoonCard._seen.contains(widget.placeId) || t == null || t <= 0) return;
    SunMoonCard._seen.add(widget.placeId);
    // Past sunset the sun runs the whole arc and slips below the horizon.
    final end = min(t, 1.02);
    setState(() => _animating = true);
    _anim
      ..value = 0
      ..animateTo(end, duration: Duration(milliseconds: (end / _arcPerSecond * 1000).round()), curve: Curves.linear)
          .whenCompleteOrCancel(() {
        if (mounted) setState(() => _animating = false);
      });
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final forecast = widget.forecast;
    final nowUtc = DateTime.now().toUtc();
    final phase = moonPhaseIndex(nowUtc);
    final today = forecast.today;
    final now = forecast.localNow();
    final seenBefore = SunMoonCard._seen.contains(widget.placeId);
    return ModuleCard(
      title: l10n.sunMoon,
      padding: const EdgeInsets.fromLTRB(S.padSm, S.padSm, S.padSm, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SizedBox.square(dimension: 20, child: CustomPaint(painter: MoonPhasePainter(moonAge(nowUtc)))),
              const SizedBox(width: 6),
              Text(moonPhaseNames[phase], style: S.md().copyWith(fontSize: 14)),
            ],
          ),
          Semantics(
            label: l10n.sunLabel(today.sunrise == null ? '--' : hhmm(today.sunrise!),
                today.sunset == null ? '--' : hhmm(today.sunset!)),
            excludeSemantics: true,
            child: FirstVisible(
              onVisible: _start,
              child: SizedBox(
                height: 167,
                child: AnimatedBuilder(
                  animation: _anim,
                  builder: (_, _) => CustomPaint(
                    painter: SunArcPainter(
                      sunrise: today.sunrise,
                      sunset: today.sunset,
                      now: now,
                      // Before the animation has run, start with an empty arc.
                      position: _animating ? _anim.value : (seenBefore ? null : 0),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Moon disc: dark with the lit part in white (age 0 = new, 0.5 = full).
class MoonPhasePainter extends CustomPainter {
  MoonPhasePainter(this.age);
  final double age;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2 - 1;
    final c = size.center(Offset.zero);
    canvas.drawCircle(c, r, Paint()..color = const Color(0xFF222222));
    final lit = Paint()..color = Colors.white;
    // Terminator: half disc + an ellipse whose width follows the phase.
    final k = cos(2 * pi * age); // 1 new, -1 full
    final waxing = age < 0.5;
    final half = Path()
      ..addArc(Rect.fromCircle(center: c, radius: r), waxing ? -pi / 2 : pi / 2, pi);
    final ellipse = Path()..addOval(Rect.fromCenter(center: c, width: 2 * r * k.abs(), height: 2 * r));
    final shape = k > 0
        ? Path.combine(PathOperation.difference, half, ellipse)
        : Path.combine(PathOperation.union, half, ellipse);
    canvas.drawPath(shape, lit);
    canvas.drawCircle(c, r, Paint()
      ..style = PaintingStyle.stroke
      ..color = Colors.white
      ..strokeWidth = 1.2);
  }

  @override
  bool shouldRepaint(MoonPhasePainter old) => old.age != age;
}

/// Sun path: solid half-ellipse, shaded area up to
/// the sun's position, horizon line, yellow dots at sunrise/sunset.
class SunArcPainter extends CustomPainter {
  SunArcPainter({required this.sunrise, required this.sunset, required this.now, this.position});

  final DateTime? sunrise, sunset;
  final DateTime now;

  /// Overrides the sun's place on the arc (0 = sunrise, 1 = sunset) while
  /// the intro animation runs.
  final double? position;

  /// How far through the day the sun is (may be < 0 or > 1), or null.
  static double? fraction(DailyPoint day, DateTime now) {
    final rise = day.sunrise, set = day.sunset;
    if (rise == null || set == null) return null;
    final total = set.difference(rise).inSeconds;
    if (total <= 0) return null;
    return now.difference(rise).inSeconds / total;
  }

  // Muted gold of the classic app: translucent fill, deeper gold dots.
  static const fill = Color(0x33FBD72F);
  static const ball = Color(0xFFDDBA00);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final base = size.height - 34; // horizon
    final left = w * 0.06, right = w * 0.62;
    final cx = (left + right) / 2, rx = (right - left) / 2, ry = base - 18;
    final arcRect = Rect.fromCenter(center: Offset(cx, base), width: rx * 2, height: ry * 2);

    double? frac = position;
    if (frac == null && sunrise != null && sunset != null) {
      final total = sunset!.difference(sunrise!).inSeconds;
      final done = now.difference(sunrise!).inSeconds;
      if (total > 0) frac = done / total;
    }

    // Shaded area under the arc from sunrise to now.
    if (frac != null && frac > 0) {
      final f = frac.clamp(0.0, 1.0);
      final x = left + 2 * rx * f;
      canvas.save();
      canvas.clipRect(Rect.fromLTRB(left, 0, x, base));
      canvas.drawPath(Path()..addArc(arcRect, pi, pi), Paint()..color = fill);
      canvas.restore();
    }

    // The sun's path: a thin, barely visible white line.
    canvas.drawArc(arcRect, pi, pi, false, Paint()
      ..color = const Color(0x4DFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1);

    // Horizon.
    canvas.drawLine(Offset(0, base), Offset(w, base), Paint()
      ..color = const Color(0xBB404040)
      ..strokeWidth = 1.5);
    canvas.drawLine(Offset(0, base + 1.5), Offset(w, base + 1.5), Paint()
      ..color = const Color(0x55A0A0A0)
      ..strokeWidth = 1);

    // Sunrise / sunset dots and times.
    final dot = Paint()..color = ball;
    canvas.drawCircle(Offset(left, base), 4.5, dot);
    canvas.drawCircle(Offset(right, base), 4.5, dot);
    _text(canvas, sunrise == null ? '--' : hhmm(sunrise!), Offset(left, base + 8));
    _text(canvas, sunset == null ? '--' : hhmm(sunset!), Offset(right, base + 8));

    // The sun on the arc while it is up.
    if (frac != null && frac >= 0 && frac <= 1) {
      final x = left + 2 * rx * frac;
      final y = base - _arcY(x, cx, rx, ry);
      final p = Paint()
        ..color = ball
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeCap = StrokeCap.round;
      canvas.drawCircle(Offset(x, y), 5, p);
      for (var i = 0; i < 8; i++) {
        final a = i * pi / 4;
        final d = Offset(cos(a), sin(a));
        canvas.drawLine(Offset(x, y) + d * 7.5, Offset(x, y) + d * 10.5, p);
      }
    }
  }

  double _arcY(double x, double cx, double rx, double ry) {
    final t = ((x - cx) / rx).clamp(-1.0, 1.0);
    return ry * sqrt(1 - t * t);
  }

  void _text(Canvas canvas, String s, Offset at) {
    final tp = TextPainter(
      text: TextSpan(text: s, style: S.md().copyWith(fontSize: 13)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, at.translate(-tp.width / 2 + 6, 0));
  }

  @override
  bool shouldRepaint(SunArcPainter old) =>
      old.now != now || old.sunrise != sunrise || old.sunset != sunset || old.position != position;
}
