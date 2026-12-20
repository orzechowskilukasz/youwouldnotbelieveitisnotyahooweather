import 'package:material_ui/material_ui.dart';

import '../style.dart';

/// 1dp solid line under a module title (`Line.Solid`, 8dp margins).
class SolidLine extends StatelessWidget {
  const SolidLine({super.key, this.margin = const EdgeInsets.symmetric(vertical: 8)});
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) =>
      Padding(padding: margin, child: Container(height: 1, color: S.forecastGray));
}

/// Dotted separator (`dotted_line_624`).
class DottedLine extends StatelessWidget {
  const DottedLine({super.key, this.vertical = false, this.color = const Color(0x66FFFFFF)});
  final bool vertical;
  final Color color;

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: vertical ? const Size(1, double.infinity) : const Size(double.infinity, 1),
        painter: _DotsPainter(vertical, color),
      );
}

class _DotsPainter extends CustomPainter {
  _DotsPainter(this.vertical, this.color);
  final bool vertical;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    const step = 4.0, dot = 1.6;
    final len = vertical ? size.height : size.width;
    for (var x = 0.0; x < len; x += step) {
      canvas.drawRect(
        vertical ? Rect.fromLTWH(0, x, 1, dot) : Rect.fromLTWH(x, 0, dot, 1),
        p,
      );
    }
  }

  @override
  bool shouldRepaint(_DotsPainter old) => old.vertical != vertical || old.color != color;
}

/// Dashed line used by the wind and sun views.
void drawDashedLine(Canvas c, Offset a, Offset b, Paint p, {double dash = 4, double gap = 4}) {
  final d = b - a;
  final len = d.distance;
  if (len == 0) return;
  final dir = d / len;
  for (var t = 0.0; t < len; t += dash + gap) {
    c.drawLine(a + dir * t, a + dir * (t + dash).clamp(0, len), p);
  }
}

/// The ⠿-like grip (four columns of dots) shown at the top-right of
/// reorderable modules.
class Grip extends StatelessWidget {
  const Grip({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(width: 26, height: 14, child: CustomPaint(painter: _GripPainter()));
}

class _GripPainter extends CustomPainter {
  const _GripPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final dark = Paint()..color = const Color(0x99000000);
    final light = Paint()..color = const Color(0x88FFFFFF);
    for (var col = 0; col < 4; col++) {
      for (var row = 0; row < 2; row++) {
        final o = Offset(3 + col * 6.5 + row * 1.5, 4 + row * 6);
        canvas.drawCircle(o.translate(0.6, 0.8), 2.4, dark);
        canvas.drawCircle(o, 2.1, light);
      }
    }
  }

  @override
  bool shouldRepaint(_GripPainter oldDelegate) => false;
}
