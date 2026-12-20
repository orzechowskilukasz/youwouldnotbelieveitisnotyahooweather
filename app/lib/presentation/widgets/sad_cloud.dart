import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

/// The classic app's "no data" cloud: a sad cloud with a tear that keeps
/// rolling down (0.5 px per frame, fading in and out).
class SadCloud extends StatefulWidget {
  const SadCloud({super.key, this.width = 120});
  final double width;

  @override
  State<SadCloud> createState() => _SadCloudState();
}

class _SadCloudState extends State<SadCloud> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker((e) => _t.value = e.inMilliseconds / 1000.0)..start();
  final _t = ValueNotifier<double>(0);

  @override
  void dispose() {
    _ticker.dispose();
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SizedBox(
          width: widget.width,
          height: widget.width * 0.9,
          child: CustomPaint(painter: _SadCloudPainter(_t)),
        ),
      );
}

class _SadCloudPainter extends CustomPainter {
  _SadCloudPainter(this.t) : super(repaint: t);
  final ValueNotifier<double> t;

  // Alpha steps for the tear along its 36 px path.
  static const _alpha = [50, 150, 200, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255,
    255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 255, 200, 150, 100, 50, 0];

  @override
  void paint(Canvas canvas, Size size) {
    final u = size.width / 100;
    final line = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3 * u
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    // Cloud outline.
    final cloud = Path()
      ..moveTo(22 * u, 62 * u)
      ..arcToPoint(Offset(24 * u, 38 * u), radius: Radius.circular(12 * u))
      ..arcToPoint(Offset(56 * u, 22 * u), radius: Radius.circular(19 * u))
      ..arcToPoint(Offset(80 * u, 38 * u), radius: Radius.circular(16 * u))
      ..arcToPoint(Offset(80 * u, 62 * u), radius: Radius.circular(12 * u))
      ..close();
    canvas.drawPath(cloud, line);
    // Sad face.
    final face = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(40 * u, 44 * u), 2.2 * u, face);
    canvas.drawCircle(Offset(62 * u, 44 * u), 2.2 * u, face);
    canvas.drawArc(Rect.fromCenter(center: Offset(51 * u, 58 * u), width: 16 * u, height: 9 * u), 3.5, 2.4, false,
        line..strokeWidth = 2 * u);
    // Tear: 36 px of travel at 0.5 px / frame (60 fps) = 1.2 s per drop.
    final pos = (t.value * 30) % 36;
    final a = _alpha[pos.floor().clamp(0, _alpha.length - 1)];
    final y = 50 * u + pos * u * 0.9;
    final tear = Path()
      ..moveTo(36 * u, y)
      ..quadraticBezierTo(38.5 * u, y + 3.5 * u, 38.2 * u, y + 4.8 * u)
      ..arcToPoint(Offset(33.8 * u, y + 4.8 * u), radius: Radius.circular(2.3 * u))
      ..quadraticBezierTo(33.5 * u, y + 3.5 * u, 36 * u, y)
      ..close();
    canvas.drawPath(tear, Paint()..color = const Color(0xFF9ECEF8).withAlpha(a));
  }

  @override
  bool shouldRepaint(_SadCloudPainter old) => false;
}
