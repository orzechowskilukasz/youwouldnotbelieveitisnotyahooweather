import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/weather.dart';
import '../style.dart';
import 'first_visible.dart';
import '../../l10n/l10n.dart';

/// The next two hours of precipitation, shown next to the big temperature
/// when rain or snow is on the way: drops fall across the graph, three
/// drops land on the chances for +30, +60 and +90 minutes, then the dashed
/// line and the shading fade in.
class NearTermGraph extends StatefulWidget {
  const NearTermGraph({super.key, required this.points});

  /// Nine 15-minute steps starting at most 15 minutes ago.
  final List<NearTermPoint> points;

  /// The steps to show, or null when no precipitation is expected (needs
  /// both a non-zero amount and chance).
  static List<NearTermPoint>? stepsFor(Forecast f) {
    final from = f.localNow().subtract(const Duration(minutes: 15));
    final steps = f.nearTerm.where((p) => p.time.isAfter(from)).take(9).toList();
    if (steps.length < 7) return null;
    final wet = steps.any((p) => p.precipitation > 0) && steps.any((p) => p.probability > 0);
    return wet ? steps : null;
  }

  @override
  State<NearTermGraph> createState() => _NearTermGraphState();
}

class _NearTermGraphState extends State<NearTermGraph> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker((e) => _clock.value = e.inMicroseconds / 1000.0);
  final _clock = ValueNotifier<double>(-1); // ms since the animation started; -1 = not started
  _Scene? _scene;

  bool get _snow {
    final p = widget.points;
    return p.any((x) => x.snowfall > 0) && p.where((x) => x.snowfall > 0).length * 2 >= p.where((x) => x.precipitation > 0).length;
  }

  void _start() {
    if (!mounted) return;
    _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return Semantics(
      label: '${l10n.precipNext2h}'
          '${[for (final i in [2, 4, 6]) if (i < widget.points.length) '${i * 15} min ${widget.points[i].probability}%'].join(', ')}',
      excludeSemantics: true,
      child: FirstVisible(
        onVisible: _start,
        child: LayoutBuilder(builder: (context, c) {
          final size = Size(c.maxWidth, c.maxHeight);
          if (_scene == null || _scene!.size != size) {
            _scene = _Scene(size, widget.points, _snow, dpr, Random());
          }
          final scene = _scene!;
          return RepaintBoundary(
            child: CustomPaint(
              size: size,
              painter: _NearTermPainter(scene, _clock, onDone: () {
                if (_ticker.isActive) _ticker.stop();
              }),
            ),
          );
        }),
      ),
    );
  }
}

/// Precomputed geometry and the drops' schedules (times in ms).
class _Scene {
  _Scene(this.size, this.points, this.snow, double dpr, Random rnd) {
    final w = size.width, h = size.height;
    section = w / 8;
    tickH = h * 0.054;
    baseLine = h - S.textMd - tickH;
    final topLabel = _text('100%', 0x80FFFFFF);
    unitH = (baseLine - 1 - (topLabel.height + 2)) / 100;
    // Point drops: one per marker, each falling for "y / 1 % of height × 10 ms".
    var at = 0.0;
    for (final i in [2, 4, 6]) {
      final p = i < points.length ? points[i].probability : -1;
      final y1 = p < 0 ? -1.0 : probY(p);
      final dur = (y1 < 0 ? 0.0 : y1 / max(1.0, h / 100) * 10) + (snow ? 1000 : 0);
      pointDrops.add(_PointDrop(x: section * i, y1: y1, start: at, duration: dur));
      at += dur;
    }
    lineFadeStart = at + 750;
    shadeFadeStart = lineFadeStart + 500;
    stop = shadeFadeStart + 500 + 2000;
    // Random drops all over the graph until the end (at least 4).
    final n = max(4, (w * dpr * 0.02).round());
    final dur = 2000.0 + (snow ? 1000 : 0);
    for (var k = 0; k < n; k++) {
      var t = rnd.nextDouble() * dur;
      while (t + dur < stop) {
        randomDrops.add(_RandomDrop(
          x: _rand(rnd, 8, w - 16),
          y0: _rand(rnd, 0, h / 6),
          y1: _rand(rnd, h * 2 / 3 - h / 6, h * 2 / 3),
          start: t,
          duration: dur,
        ));
        t += dur;
      }
    }
  }

  final Size size;
  final List<NearTermPoint> points;
  final bool snow;
  late final double section, tickH, baseLine, unitH;
  final pointDrops = <_PointDrop>[];
  final randomDrops = <_RandomDrop>[];
  late final double lineFadeStart, shadeFadeStart, stop;

  Color get dropColor => snow ? Colors.white : const Color(0xFF9ECEF8);

  double probY(int p) => baseLine - 1 - unitH * p;

  static double _rand(Random r, double a, double b) => b <= a ? a : a + r.nextDouble() * (b - a);

  static TextPainter _text(String s, int argb, {bool shadow = false}) => TextPainter(
        text: TextSpan(
          text: s,
          style: TextStyle(
            fontFamily: S.font,
            fontSize: S.textMd,
            color: Color(argb),
            shadows: shadow ? const [Shadow(color: Color(0x4D000000), offset: Offset(-1, -1), blurRadius: 1)] : null,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
}

class _PointDrop {
  _PointDrop({required this.x, required this.y1, required this.start, required this.duration});
  final double x, y1, start, duration;
}

class _RandomDrop {
  _RandomDrop({required this.x, required this.y0, required this.y1, required this.start, required this.duration});
  final double x, y0, y1, start, duration;
}

class _NearTermPainter extends CustomPainter {
  _NearTermPainter(this.s, this.clock, {required this.onDone}) : super(repaint: clock);

  final _Scene s;
  final ValueNotifier<double> clock;
  final VoidCallback onDone;

  static const _ripple = 750.0;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final started = clock.value >= 0;
    // Once finished, draw the final state (and let the ticker stop).
    final t = started ? min(clock.value, s.stop) : 0.0;
    if (started && clock.value >= s.stop) WidgetsBinding.instance.addPostFrameCallback((_) => onDone());

    // Labels: 30 / 60 / 90 under the ticks, 100 % / 50 % / min on the right.
    for (final (i, label) in [(2, '30'), (4, '60'), (6, '90')]) {
      final tp = _Scene._text(label, 0xFFFFFFFF, shadow: true);
      tp.paint(canvas, Offset(s.section * i - tp.width / 2, size.height - tp.height));
    }
    void right(String text, double baselineY) {
      final tp = _Scene._text(text, 0x80FFFFFF);
      tp.paint(canvas, Offset(w - tp.width, baselineY - tp.height));
    }

    right('100%', _Scene._text('100%', 0).height);
    right('50%', s.probY(50) + S.textMd * 0.45);
    right('min', size.height);

    // Dashed axis with seven ticks.
    final axis = Paint()
      ..color = const Color(0x4DFFFFFF)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    _dashed(canvas, Offset(0, s.baseLine), Offset(w, s.baseLine), 2, axis);
    for (var i = 1; i <= 7; i++) {
      _dashed(canvas, Offset(s.section * i, s.baseLine), Offset(s.section * i, s.baseLine - s.tickH), 2, axis);
    }

    // Data line and shading, fading in after the drops have landed.
    final lineA = ((t - s.lineFadeStart) / 500).clamp(0.0, 1.0);
    final shadeA = ((t - s.shadeFadeStart) / 500).clamp(0.0, 1.0);
    final pts = [
      for (var i = 0; i < s.points.length && i < 9; i++) Offset(s.section * i, s.probY(s.points[i].probability)),
    ];
    if (pts.length > 1 && (lineA > 0 || shadeA > 0)) {
      final c = s.dropColor;
      if (shadeA > 0) {
        final area = Path()..moveTo(pts.first.dx, pts.first.dy);
        for (final p in pts.skip(1)) {
          area.lineTo(p.dx, p.dy);
        }
        area
          ..lineTo(pts.last.dx, s.baseLine)
          ..lineTo(pts.first.dx, s.baseLine)
          ..close();
        final a = (84 * shadeA).round();
        canvas.drawPath(
          area.shift(const Offset(0, 1)),
          Paint()
            ..shader = LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [c.withAlpha(a), c.withAlpha(a), c.withAlpha(0), c.withAlpha(0)],
              stops: const [0, 0.4, 0.75, 1],
            ).createShader(Offset.zero & size),
        );
      }
      if (lineA > 0) {
        final line = Paint()
          ..color = c.withValues(alpha: lineA)
          ..strokeWidth = 1
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round;
        for (var i = 1; i < pts.length; i++) {
          _dashed(canvas, pts[i - 1], pts[i], 3, line);
        }
      }
    }

    if (!started) return;

    // Random drops: fall from the top sixth to around two thirds, growing
    // and fading (alpha 0 → 50 % at 20 % → ~3 % → 0).
    for (final d in s.randomDrops) {
      final f = (t - d.start) / d.duration;
      if (f <= 0 || f > 1) continue;
      final alpha = f < 0.2 ? f / 0.2 * 0.5 : (f < 0.9 ? 0.5 - (f - 0.2) / 0.7 * 0.47 : 0.03 * (1 - f) / 0.1);
      _drop(canvas, Offset(d.x, d.y0 + f * (d.y1 - d.y0)), f, alpha);
    }

    // Point drops: fall to the chance at +30/60/90 min, then a dot with a ripple.
    final dot = Paint()..color = s.dropColor;
    for (final d in s.pointDrops) {
      if (d.y1 < 0 || t < d.start) continue;
      final f = (t - d.start) / d.duration;
      if (f < 1) {
        final grow = f * 2 > 1 ? 2 - f * 2 : f * 2;
        final scale = grow * 0.38 + 0.62;
        final y = f * (d.y1 - (_dropH / 2 * scale + s.size.height * 0.03));
        _drop(canvas, Offset(d.x, y), scale, 1);
        continue;
      }
      canvas.drawCircle(Offset(d.x, d.y1), 3, dot);
      final r = (t - d.start - d.duration) / _ripple;
      if (r < 1) {
        final fade = 1 - Curves.easeIn.transform(r);
        canvas.drawCircle(Offset(d.x, d.y1), 6 * r, Paint()..color = s.dropColor.withValues(alpha: fade));
      }
    }
  }

  static const _dropH = 12.0;

  /// A raindrop (or a snowflake) centred horizontally on [top].dx.
  void _drop(Canvas canvas, Offset top, double scale, double alpha) {
    if (scale <= 0 || alpha <= 0) return;
    final paint = Paint()..color = s.dropColor.withValues(alpha: alpha.clamp(0.0, 1.0));
    canvas.save();
    canvas.translate(top.dx, top.dy);
    canvas.scale(scale);
    if (s.snow) {
      canvas.drawCircle(const Offset(0, 4), 3.2, paint);
    } else {
      final p = Path()
        ..moveTo(0, 0)
        ..quadraticBezierTo(4.6, 6.5, 4.0, 8.6)
        ..arcToPoint(const Offset(-4.0, 8.6), radius: const Radius.circular(4.2))
        ..quadraticBezierTo(-4.6, 6.5, 0, 0)
        ..close();
      canvas.drawPath(p, paint);
    }
    canvas.restore();
  }

  static void _dashed(Canvas c, Offset a, Offset b, double dash, Paint p) {
    final len = (b - a).distance;
    if (len == 0) return;
    final dir = (b - a) / len;
    for (var d = 0.0; d < len; d += dash * 2) {
      c.drawLine(a + dir * d, a + dir * min(d + dash, len), p);
    }
  }

  @override
  bool shouldRepaint(_NearTermPainter old) => old.s != s;
}
