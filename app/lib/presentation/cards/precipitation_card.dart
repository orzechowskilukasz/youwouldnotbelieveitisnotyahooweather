import 'package:material_ui/material_ui.dart';

import '../../domain/weather.dart';
import '../style.dart';
import '../widgets/lines.dart';
import '../widgets/module_card.dart';
import '../../l10n/l10n.dart';

/// "Opad": chance of precipitation for morning, afternoon, evening and night.
class PrecipitationCard extends StatelessWidget {
  const PrecipitationCard({super.key, required this.forecast});
  final Forecast forecast;

  static List<String> get labels => [l10n.morning, l10n.afternoon, l10n.evening, l10n.night];

  /// Max hourly probability in 6–12, 12–17, 17–21 and 21–6 of today
  /// (or of the rest of today/tonight once a period has passed).
  static List<int> periods(Forecast f) {
    final now = f.localNow();
    final d = DateTime(now.year, now.month, now.day);
    const ranges = [(6, 12), (12, 17), (17, 21), (21, 30)];
    return [
      for (final (a, b) in ranges)
        () {
          var start = d.add(Duration(hours: a));
          var end = d.add(Duration(hours: b));
          if (end.isBefore(now)) {
            // Period already over today → show tomorrow's.
            start = start.add(const Duration(days: 1));
            end = end.add(const Duration(days: 1));
          }
          final vals = f.hourly
              .where((h) => !h.time.isBefore(start) && h.time.isBefore(end))
              .map((h) => h.precipitationProbability ?? 0);
          return vals.isEmpty ? 0 : vals.reduce((x, y) => x > y ? x : y);
        }(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final p = periods(forecast);
    return ModuleCard(
      title: l10n.precipitation,
      child: SizedBox(
        height: 104,
        child: Row(
          children: [
            for (var i = 0; i < 4; i++) ...[
              if (i > 0) const Padding(padding: EdgeInsets.only(bottom: 12), child: DottedLine(vertical: true)),
              Expanded(
                child: Semantics(
                  label: '${labels[i]}: ${p[i]}%',
                  excludeSemantics: true,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(height: 2),
                      Text('${p[i]}%', style: S.lg()),
                      const SizedBox(height: 5),
                      SizedBox.square(dimension: 29, child: CustomPaint(painter: _DropGauge(p[i] / 100))),
                      const SizedBox(height: 5),
                      Text(labels[i], style: S.md(), maxLines: 1, overflow: TextOverflow.fade, softWrap: false),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Outlined drop filled from the bottom according to the chance; crossed
/// out when there is no chance at all.
class _DropGauge extends CustomPainter {
  _DropGauge(this.fill);
  final double fill;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final path = Path()
      ..moveTo(w * 0.58, h * 0.04)
      ..cubicTo(w * 0.70, h * 0.30, w * 0.88, h * 0.48, w * 0.82, h * 0.70)
      ..cubicTo(w * 0.76, h * 0.94, w * 0.42, h * 1.0, w * 0.26, h * 0.86)
      ..cubicTo(w * 0.10, h * 0.72, w * 0.18, h * 0.50, w * 0.34, h * 0.34)
      ..cubicTo(w * 0.46, h * 0.22, w * 0.54, h * 0.14, w * 0.58, h * 0.04)
      ..close();
    if (fill > 0) {
      canvas.save();
      canvas.clipPath(path);
      final top = h * (1 - fill.clamp(0.0, 1.0));
      canvas.drawRect(Rect.fromLTRB(0, top, w, h), Paint()..color = const Color(0xFF6CB7EE));
      canvas.restore();
    }
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = Colors.white;
    canvas.drawPath(path.shift(const Offset(0.7, 0.7)), Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..color = const Color(0x66000000));
    canvas.drawPath(path, stroke);
    if (fill <= 0) {
      // "No precipitation": a slash across the drop, with a shadow.
      final a = Offset(w * 0.12, h * 0.16), b = Offset(w * 0.90, h * 0.94);
      canvas.drawLine(a.translate(0.7, 0.7), b.translate(0.7, 0.7), Paint()
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..color = const Color(0x66000000));
      canvas.drawLine(a, b, stroke..strokeCap = StrokeCap.round);
    }
  }

  @override
  bool shouldRepaint(_DropGauge old) => old.fill != fill;
}
