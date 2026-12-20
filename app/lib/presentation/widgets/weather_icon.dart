import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../domain/condition.dart';

/// Thin-line weather icons in the style of the classic app:
/// yellow outlined sun with rays, white outlined clouds with a soft dark
/// edge, white crescent moon, blue drops.
class WeatherIcon extends StatelessWidget {
  const WeatherIcon({super.key, required this.kind, this.isDay = true, this.size = 29});

  final IconKind kind;
  final bool isDay;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
        dimension: size,
        child: CustomPaint(painter: WeatherIconPainter(kind, isDay)),
      );
}

class WeatherIconPainter extends CustomPainter {
  WeatherIconPainter(this.kind, this.isDay);

  final IconKind kind;
  final bool isDay;

  static const sunColor = Color(0xFFF7D43B);
  static const dropColor = Color(0xFF6CB7EE);
  static const boltColor = Color(0xFFF7D43B);

  late double _u; // 1 unit = size/100
  late Canvas _c;

  Paint _stroke(Color c, double w) => Paint()
    ..color = c
    ..style = PaintingStyle.stroke
    ..strokeWidth = w * _u
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..isAntiAlias = true;


  @override
  void paint(Canvas canvas, Size size) {
    _c = canvas;
    _u = size.shortestSide / 100;
    // Layer so clouds can erase what is behind them (sun rays, moon).
    canvas.saveLayer(Offset.zero & size, Paint());
    // Artwork is drawn on a 100×100 grid with margins; enlarge it so it
    // fills the box like the original icons do.
    final c = size.center(Offset.zero);
    canvas.translate(c.dx, c.dy);
    canvas.scale(1.18);
    canvas.translate(-c.dx, -c.dy);
    _paintKind();
    canvas.restore();
  }

  void _paintKind() {
    switch (kind) {
      case IconKind.clear:
        isDay ? _sun(const Offset(50, 50), 19, rays: true) : _moon(const Offset(52, 50), 30);
      case IconKind.mostlyClear:
        isDay ? _sun(const Offset(40, 42), 17, rays: true) : _moon(const Offset(44, 40), 25);
        _cloud(const Offset(66, 68), 0.52);
      case IconKind.partlyCloudy:
        isDay ? _sun(const Offset(38, 38), 14, rays: true) : _moon(const Offset(40, 36), 21);
        _cloud(const Offset(58, 64), 0.78);
      case IconKind.cloudy:
        _cloud(const Offset(50, 58), 1.0);
      case IconKind.fog:
        _cloud(const Offset(50, 46), 0.85);
        for (var i = 0; i < 3; i++) {
          final y = 74.0 + i * 9;
          _shadowLine(Offset(20 + i * 4, y), Offset(80 - i * 4, y));
        }
      case IconKind.drizzle:
        _cloud(const Offset(50, 44), 0.85);
        _drop(const Offset(42, 78), 0.6);
        _drop(const Offset(58, 84), 0.6);
      case IconKind.rain:
        _cloud(const Offset(50, 44), 0.85);
        _drop(const Offset(38, 76), 0.85);
        _drop(const Offset(54, 84), 0.85);
      case IconKind.heavyRain:
        _cloud(const Offset(50, 42), 0.85);
        _drop(const Offset(32, 74), 0.8);
        _drop(const Offset(46, 84), 0.8);
        _drop(const Offset(60, 74), 0.8);
        _drop(const Offset(72, 84), 0.8);
      case IconKind.showers:
        isDay ? _sun(const Offset(34, 30), 12, rays: true) : _moon(const Offset(36, 28), 18);
        _cloud(const Offset(56, 50), 0.78);
        _drop(const Offset(46, 80), 0.75);
        _drop(const Offset(62, 86), 0.75);
      case IconKind.freezingRain:
        _cloud(const Offset(50, 44), 0.85);
        _drop(const Offset(38, 78), 0.75);
        _flake(const Offset(60, 82), 7);
      case IconKind.snow:
        _cloud(const Offset(50, 44), 0.85);
        _flake(const Offset(38, 78), 7);
        _flake(const Offset(60, 84), 7);
      case IconKind.heavySnow:
        _cloud(const Offset(50, 42), 0.85);
        _flake(const Offset(30, 76), 6.5);
        _flake(const Offset(50, 86), 6.5);
        _flake(const Offset(70, 76), 6.5);
      case IconKind.sleet:
        _cloud(const Offset(50, 44), 0.85);
        _flake(const Offset(38, 80), 7);
        _drop(const Offset(60, 80), 0.75);
      case IconKind.thunder:
        _cloud(const Offset(50, 42), 0.85);
        _bolt(const Offset(50, 64));
      case IconKind.hail:
        _cloud(const Offset(50, 42), 0.85);
        _bolt(const Offset(44, 64));
        for (final o in const [Offset(66, 76), Offset(72, 88), Offset(30, 84)]) {
          _c.drawCircle(o * _u, 3.4 * _u, _stroke(Colors.white, 2.6));
        }
    }
  }

  void _sun(Offset center, double r, {bool rays = true}) {
    final c = center * _u;
    final p = _stroke(sunColor, max(4.2, r * 0.3));
    final shadow = _stroke(const Color(0x55000000), max(4.2, r * 0.3));
    _c.drawCircle(c.translate(0.8 * _u, 0.8 * _u), r * _u, shadow);
    _c.drawCircle(c, r * _u, p);
    if (!rays) return;
    for (var i = 0; i < 8; i++) {
      final a = i * pi / 4 - pi / 2;
      final a1 = Offset(cos(a), sin(a));
      final from = c + a1 * (r + 7) * _u;
      final to = c + a1 * (r + 15) * _u;
      _c.drawLine(from.translate(0.8 * _u, 0.8 * _u), to.translate(0.8 * _u, 0.8 * _u), shadow);
      _c.drawLine(from, to, p);
    }
  }

  void _moon(Offset center, double r) {
    final c = center * _u;
    final outer = Path()..addOval(Rect.fromCircle(center: c, radius: r * _u));
    final inner = Path()..addOval(Rect.fromCircle(center: c.translate(r * 0.55 * _u, -r * 0.35 * _u), radius: r * 0.82 * _u));
    final crescent = Path.combine(PathOperation.difference, outer, inner);
    _c.drawPath(crescent.shift(Offset(0.8 * _u, 0.8 * _u)), _stroke(const Color(0x66000000), 5));
    _c.drawPath(crescent, _stroke(Colors.white, 4.2));
  }

  /// Cloud with flat bottom; [center] is the middle of the cloud body.
  void _cloud(Offset center, double scale) {
    final s = scale * _u;
    Offset p(double x, double y) => Offset(center.dx * _u + x * s, center.dy * _u + y * s);
    final path = Path()
      ..moveTo(p(-30, 16).dx, p(-30, 16).dy)
      ..arcToPoint(p(-28, -6), radius: Radius.circular(12 * s))
      ..arcToPoint(p(-6, -20), radius: Radius.circular(15 * s))
      ..arcToPoint(p(24, -12), radius: Radius.circular(20 * s))
      ..arcToPoint(p(30, 16), radius: Radius.circular(15 * s))
      ..close();
    // Punch out whatever is behind (sun, moon) so the cloud stays a pure
    // outline, and leave a small gap around it so the sun or moon reads as
    // sitting *behind* the cloud rather than stuck into it.
    _c.drawPath(path, Paint()..blendMode = BlendMode.clear);
    _c.drawPath(path, _stroke(Colors.transparent, 4.6 * scale.clamp(0.6, 1.0) + 9)..blendMode = BlendMode.clear);
    _c.drawPath(path.shift(Offset(1.0 * _u, 1.0 * _u)), _stroke(const Color(0x77000000), 5.2 * scale.clamp(0.6, 1.0)));
    _c.drawPath(path, _stroke(Colors.white, 4.6 * scale.clamp(0.6, 1.0)));
  }

  void _drop(Offset at, double scale) {
    final s = scale * _u;
    final o = at * _u;
    final path = Path()
      ..moveTo(o.dx + 3 * s, o.dy - 11 * s)
      ..quadraticBezierTo(o.dx + 7 * s, o.dy - 1 * s, o.dx + 5 * s, o.dy + 3 * s)
      ..arcToPoint(Offset(o.dx - 5 * s, o.dy + 1 * s), radius: Radius.circular(5.2 * s))
      ..quadraticBezierTo(o.dx - 4 * s, o.dy - 4 * s, o.dx + 3 * s, o.dy - 11 * s)
      ..close();
    // Filled drops, with the outline kept so they stay the same size.
    _c.drawPath(path.shift(Offset(0.6 * _u, 0.6 * _u)), _stroke(const Color(0x55000000), 2.6));
    _c.drawPath(path, Paint()..color = dropColor..isAntiAlias = true);
    _c.drawPath(path, _stroke(dropColor, 2.4));
  }

  void _flake(Offset at, double r) {
    final o = at * _u;
    final p = _stroke(Colors.white, 2.6);
    for (var i = 0; i < 3; i++) {
      final a = i * pi / 3 + pi / 2;
      final d = Offset(cos(a), sin(a)) * r * _u;
      _c.drawLine(o - d, o + d, p);
    }
  }

  void _bolt(Offset at) {
    final o = at;
    final path = Path()
      ..moveTo((o.dx + 4) * _u, (o.dy - 4) * _u)
      ..lineTo((o.dx - 6) * _u, (o.dy + 12) * _u)
      ..lineTo((o.dx + 2) * _u, (o.dy + 12) * _u)
      ..lineTo((o.dx - 4) * _u, (o.dy + 28) * _u)
      ..lineTo((o.dx + 12) * _u, (o.dy + 6) * _u)
      ..lineTo((o.dx + 3) * _u, (o.dy + 6) * _u)
      ..lineTo((o.dx + 9) * _u, (o.dy - 4) * _u)
      ..close();
    _c.drawPath(path.shift(Offset(0.6 * _u, 0.6 * _u)), _stroke(const Color(0x55000000), 3.0));
    _c.drawPath(path, _stroke(boltColor, 2.8)..strokeJoin = StrokeJoin.round);
  }

  void _shadowLine(Offset a, Offset b) {
    _c.drawLine((a + const Offset(0.8, 0.8)) * _u, (b + const Offset(0.8, 0.8)) * _u, _stroke(const Color(0x66000000), 4.4));
    _c.drawLine(a * _u, b * _u, _stroke(Colors.white, 4.2));
  }

  @override
  bool shouldRepaint(WeatherIconPainter old) => old.kind != kind || old.isDay != isDay;
}
