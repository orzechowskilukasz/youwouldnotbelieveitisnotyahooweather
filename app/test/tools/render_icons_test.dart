// Renders the weather icons to PNG files.
//
//   ICON_OUT=android/app/src/main/res/drawable-nodpi flutter test test/tools/render_icons_test.dart
//
// writes wi_<name>.png (used by the Android home-screen widgets) and, with
// ICON_SHEET=path.png, a contact sheet for checking the drawings.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pogoda/domain/condition.dart';
import 'package:pogoda/presentation/widgets/weather_icon.dart';
import 'package:pogoda/widgets_sync/widget_snapshot.dart';

Future<List<int>> _png(IconKind k, bool day, double px, {Color? bg}) async {
  final rec = ui.PictureRecorder();
  final canvas = Canvas(rec);
  if (bg != null) canvas.drawRect(Rect.fromLTWH(0, 0, px, px), Paint()..color = bg);
  WeatherIconPainter(k, day).paint(canvas, Size(px, px));
  final img = await rec.endRecording().toImage(px.toInt(), px.toInt());
  final data = await img.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

void main() {
  test('render icons', () async {
    final out = Platform.environment['ICON_OUT'];
    final sheet = Platform.environment['ICON_SHEET'];
    if (out == null && sheet == null) return; // not a real test
    final variants = <(IconKind, bool)>[];
    for (final k in IconKind.values) {
      final name = widgetIconName(k, true);
      variants.add((k, true));
      if (name.endsWith('_day')) variants.add((k, false));
    }
    if (out != null) {
      Directory(out).createSync(recursive: true);
      for (final (k, d) in variants) {
        File('$out/wi_${widgetIconName(k, d)}.png').writeAsBytesSync(await _png(k, d, 144));
      }
    }
    if (sheet != null) {
      const cell = 120.0;
      final rec = ui.PictureRecorder();
      final canvas = Canvas(rec);
      final cols = 6;
      final rows = (variants.length / cols).ceil();
      canvas.drawRect(Rect.fromLTWH(0, 0, cols * cell, rows * cell), Paint()..color = const Color(0xFF34527E));
      for (var i = 0; i < variants.length; i++) {
        canvas.save();
        canvas.translate((i % cols) * cell + 10, (i ~/ cols) * cell + 10);
        WeatherIconPainter(variants[i].$1, variants[i].$2).paint(canvas, const Size(cell - 20, cell - 20));
        canvas.restore();
      }
      final img = await rec.endRecording().toImage((cols * cell).toInt(), (rows * cell).toInt());
      final data = await img.toByteData(format: ui.ImageByteFormat.png);
      File(sheet).writeAsBytesSync(data!.buffer.asUint8List());
    }
  });
}
