import 'dart:math';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../style.dart';
import 'first_visible.dart';
import 'lines.dart';

/// "Chłodny wiatr −8°" strip under the current temperature: a dotted line
/// above, snowflakes drifting through a 45 dp window with faded edges (10 s
/// loop), an animated wind glyph over them (played once when first seen)
/// and the text.
class WindChillBadge extends StatelessWidget {
  const WindChillBadge({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
        label: text,
        excludeSemantics: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DottedLine(),
            SizedBox(
              height: 38,
              // The 45 dp flake window with the glyph 3 dp in; the text
              // starts just past the window so drifting flakes never cross
              // the letters.
              child: Stack(
                children: [
                  const Positioned(left: 0, top: 3, bottom: 0, width: 45, child: _Flakes()),
                  const Positioned(left: 3, top: 7.5, child: _WindGlyph()),
                  Positioned(
                    left: 47,
                    right: 0,
                    top: 0,
                    bottom: 0,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: S.md(shadow: true).copyWith(fontSize: 15)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

/// Snowflakes sliding right through the window, seamless loop.
class _Flakes extends StatefulWidget {
  const _Flakes();

  @override
  State<_Flakes> createState() => _FlakesState();
}

class _FlakesState extends State<_Flakes> with SingleTickerProviderStateMixin {
  // The strip is 270 dp wide and moves 225 dp in 10 s.
  static const _strip = 270.0;
  static const _speed = 22.5; // dp/s
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: (_strip / _speed * 1000).round()),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ShaderMask(
        // 15 dp faded edges.
        shaderCallback: (r) => ui.Gradient.linear(
          r.centerLeft,
          r.centerRight,
          const [Color(0x00FFFFFF), Color(0xFFFFFFFF), Color(0xFFFFFFFF), Color(0x00FFFFFF)],
          [0, 15 / r.width, 1 - 15 / r.width, 1],
        ),
        blendMode: BlendMode.dstIn,
        child: ClipRect(child: CustomPaint(painter: _FlakesPainter(_c, _strip), size: Size.infinite)),
      );
}

class _FlakesPainter extends CustomPainter {
  _FlakesPainter(this.t, this.strip) : super(repaint: t);
  final Animation<double> t;
  final double strip;

  static final List<(double, double, double)> _flakes = () {
    final r = Random(7);
    return [
      for (var i = 0; i < 18; i++) (r.nextDouble(), 0.08 + r.nextDouble() * 0.84, 1.6 + r.nextDouble() * 1.2),
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = const Color(0xCCE6E6E6)
      ..strokeWidth = 0.8
      ..strokeCap = StrokeCap.round;
    for (final (fx, fy, r) in _flakes) {
      final x = (fx * strip + t.value * strip) % strip - (strip - size.width) / 2;
      if (x < -r || x > size.width + r) continue;
      final c = Offset(x, fy * size.height);
      for (var k = 0; k < 3; k++) {
        final a = k * pi / 3 + fx * 2; // each flake turned a little differently
        final d = Offset(cos(a), sin(a)) * r;
        canvas.drawLine(c - d, c + d, p);
      }
    }
  }

  @override
  bool shouldRepaint(_FlakesPainter old) => false;
}

/// Three gusts that draw themselves from the left and curl up (top), out
/// (middle) and down (bottom), then wipe away from the left. Twice, then a
/// last draw that stays (about 3.9 s).
class _WindGlyph extends StatefulWidget {
  const _WindGlyph();

  @override
  State<_WindGlyph> createState() => _WindGlyphState();
}

class _WindGlyphState extends State<_WindGlyph> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 3900));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FirstVisible(
        onVisible: () => _c.forward(),
        child: CustomPaint(size: const Size(25, 23), painter: _GlyphPainter(_c)),
      );
}

class _GlyphPainter extends CustomPainter {
  _GlyphPainter(this.t) : super(repaint: t);
  final Animation<double> t;

  // Gust paths in the 25×23 dp box: (path, delay within a stroke phase).
  static final List<(Path, double)> _gusts = [
    // Middle, longest: out to the right and curling up over itself.
    (
      Path()
        ..moveTo(1.5, 13)
        ..lineTo(18, 13)
        ..arcTo(Rect.fromCircle(center: const Offset(18, 9.4), radius: 3.6), pi / 2, -1.5 * pi, false),
      0.0
    ),
    // Top: short, curling up.
    (
      Path()
        ..moveTo(3, 10)
        ..lineTo(9.5, 10)
        ..arcTo(Rect.fromCircle(center: const Offset(9.5, 6.4), radius: 3.6), pi / 2, -1.5 * pi, false),
      0.25
    ),
    // Bottom: curling down.
    (
      Path()
        ..moveTo(1.5, 16)
        ..lineTo(9.5, 16)
        ..arcTo(Rect.fromCircle(center: const Offset(9.5, 19.4), radius: 3.4), -pi / 2, 1.5 * pi, false),
      0.4
    ),
  ];

  /// (head, tail) along each path, 0..1, at time [v] (0..1 of 3.9 s).
  /// Frames: draw 13 (0.78 s), wipe 12 (0.72 s), blank 1, … , final draw 13.
  static (double, double) _phase(double v) {
    const draw = 13 / 65, wipe = 12 / 65, cycle = 26 / 65;
    if (v >= 2 * cycle) return (((v - 2 * cycle) / draw).clamp(0.0, 1.0), 0);
    final x = v % cycle;
    if (x < draw) return (x / draw, 0);
    return (1, ((x - draw) / wipe).clamp(0.0, 1.0));
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (t.value == 0) return; // not seen yet
    final (head, tail) = _phase(t.value);
    final p = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;
    final shadow = Paint()
      ..color = const Color(0x66000000)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.6);
    double stagger(double f, double delay) => ((f - delay) / (1 - delay)).clamp(0.0, 1.0);
    for (final (path, delay) in _gusts) {
      final h = stagger(head, delay), tl = stagger(tail, delay);
      if (h <= tl) continue;
      for (final m in path.computeMetrics()) {
        final seg = m.extractPath(tl * m.length, h * m.length);
        canvas.drawPath(seg.shift(const Offset(0.6, 0.8)), shadow);
        canvas.drawPath(seg, p);
      }
    }
  }

  @override
  bool shouldRepaint(_GlyphPainter old) => false;
}
