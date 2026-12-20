// Renders the launcher icon: flat, hand-drawn-Material look (a bold
// round badge, a sun behind a two-tone cloud, a 45° long shadow).
//
//   LAUNCHER_OUT=android/app/src/main/res flutter test test/tools/render_launcher_test.dart
//   LAUNCHER_IOS=ios/Runner/Assets.xcassets/AppIcon.appiconset/Icon-1024.png flutter test test/tools/render_launcher_test.dart
//
// Writes mipmap-*/ic_launcher.png (legacy, round badge) and
// mipmap-*/ic_launcher_foreground.png + ic_launcher_monochrome.png for the
// adaptive icon. With LAUNCHER_SHEET=path.png it also writes a preview.
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const bg = Color(0xFF29A3D9);
const bgDeep = Color(0xFF1E8DC4);
const sun = Color(0xFFFFC233);
const sunRay = Color(0xFFFFB300);
const cloudTop = Color(0xFFFFFFFF);
const cloudBottom = Color(0xFFDCEBF5);

/// The glyph, in a 100×100 design box centred in the canvas.
Path _sunDisc() => Path()..addOval(Rect.fromCircle(center: const Offset(40, 38), radius: 15));

Path _rays() {
  final p = Path();
  for (var i = 0; i < 8; i++) {
    final a = i * pi / 4 - pi / 8 * 0;
    final c = const Offset(40, 38) + Offset(cos(a), sin(a)) * 22.5;
    p.addRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: c, width: 5, height: 5), const Radius.circular(2.5)));
  }
  return p;
}

Path _cloud() {
  var p = Path()
    ..addRRect(RRect.fromRectAndRadius(const Rect.fromLTRB(24, 56, 80, 74), const Radius.circular(9)))
    ..addOval(Rect.fromCircle(center: const Offset(40, 57), radius: 12))
    ..addOval(Rect.fromCircle(center: const Offset(57, 51), radius: 16))
    ..addOval(Rect.fromCircle(center: const Offset(71, 60), radius: 10));
  // Merge into one outline so the shadow and two-tone fill are clean.
  p = Path.combine(PathOperation.union, p, Path()..addRect(Rect.zero));
  return p;
}

Path _silhouette() =>
    Path.combine(PathOperation.union, Path.combine(PathOperation.union, _sunDisc(), _rays()), _cloud());

/// Paints the glyph with its long shadow. [box] is where the 100×100
/// design box goes; [clip] limits the shadow (badge or whole canvas).
void paintGlyph(Canvas canvas, Rect box, {Path? clip, bool shadow = true}) {
  canvas.save();
  canvas.translate(box.left, box.top);
  canvas.scale(box.width / 100);
  if (clip != null) canvas.clipPath(clip.transform(_inverse(box)));
  if (shadow) {
    final s = _silhouette();
    canvas.saveLayer(null, Paint()..color = const Color(0x2E0B2A40));
    for (var d = 0.0; d <= 90; d += 0.75) {
      canvas.drawPath(s.shift(Offset(d, d)), Paint()..color = const Color(0xFF000000));
    }
    canvas.restore();
  }
  canvas.drawPath(_rays(), Paint()..color = sunRay);
  canvas.drawPath(_sunDisc(), Paint()..color = sun);
  // Flat Material two-tone: the sun's right half a touch darker.
  canvas.save();
  canvas.clipRect(const Rect.fromLTRB(40, 0, 100, 100));
  canvas.drawPath(_sunDisc(), Paint()..color = sunRay);
  canvas.restore();
  final cloud = _cloud();
  canvas.drawPath(cloud, Paint()..color = cloudTop);
  canvas.save();
  canvas.clipPath(cloud);
  canvas.drawRect(const Rect.fromLTRB(0, 65, 100, 100), Paint()..color = cloudBottom);
  canvas.restore();
  canvas.restore();
}

Float64List _inverse(Rect box) {
  final m = Matrix4.identity()
    ..scaleByDouble(100 / box.width, 100 / box.width, 1, 1)
    ..translateByDouble(-box.left, -box.top, 0, 1);
  return m.storage;
}

Future<List<int>> _render(double px, void Function(Canvas c, double px) draw) async {
  final rec = ui.PictureRecorder();
  draw(Canvas(rec), px);
  final img = await rec.endRecording().toImage(px.round(), px.round());
  return (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
}

/// Legacy icon: round badge filling ~92 % of the canvas.
void legacy(Canvas c, double px) {
  final r = px * 0.46;
  final centre = Offset(px / 2, px / 2);
  final badge = Path()..addOval(Rect.fromCircle(center: centre, radius: r));
  c.drawShadow(badge.shift(Offset(0, px * 0.01)), const Color(0xFF000000), px * 0.015, false);
  c.drawPath(badge, Paint()..color = bg);
  c.save();
  c.clipPath(badge);
  c.drawRect(Rect.fromLTRB(0, px / 2, px, px), Paint()..color = bgDeep.withAlpha(60));
  c.restore();
  paintGlyph(c, Rect.fromCircle(center: centre, radius: r * 0.82), clip: badge);
}

/// Adaptive foreground: glyph inside the 66/108 safe zone, shadow to the edge.
void foreground(Canvas c, double px) {
  final box = Rect.fromCircle(center: Offset(px / 2, px / 2), radius: px * 66 / 108 / 2 * 0.98);
  paintGlyph(c, box, clip: Path()..addRect(Rect.fromLTWH(0, 0, px, px)));
}

/// iOS: square, full bleed (the system rounds the corners), glyph as on
/// the adaptive icon.
void ios(Canvas c, double px) {
  c.drawRect(Rect.fromLTWH(0, 0, px, px), Paint()..color = bg);
  final box = Rect.fromCircle(center: Offset(px / 2, px / 2), radius: px * 0.4);
  paintGlyph(c, box, clip: Path()..addRect(Rect.fromLTWH(0, 0, px, px)));
}

void monochrome(Canvas c, double px) {
  final box = Rect.fromCircle(center: Offset(px / 2, px / 2), radius: px * 66 / 108 / 2 * 0.98);
  c.save();
  c.translate(box.left, box.top);
  c.scale(box.width / 100);
  c.drawPath(_silhouette(), Paint()..color = const Color(0xFFFFFFFF));
  c.restore();
}

void main() {
  test('render launcher icon', () async {
    final out = Platform.environment['LAUNCHER_OUT'];
    final sheet = Platform.environment['LAUNCHER_SHEET'];
    final iosOut = Platform.environment['LAUNCHER_IOS'];
    if (iosOut != null) File(iosOut).writeAsBytesSync(await _render(1024, ios));
    if (out == null && sheet == null) return; // not a real test
    const dens = {'mdpi': 1.0, 'hdpi': 1.5, 'xhdpi': 2.0, 'xxhdpi': 3.0, 'xxxhdpi': 4.0};
    if (out != null) {
      for (final MapEntry(key: d, value: f) in dens.entries) {
        final dir = Directory('$out/mipmap-$d')..createSync(recursive: true);
        File('${dir.path}/ic_launcher.png').writeAsBytesSync(await _render(48 * f, legacy));
        File('${dir.path}/ic_launcher_foreground.png').writeAsBytesSync(await _render(108 * f, foreground));
        File('${dir.path}/ic_launcher_monochrome.png').writeAsBytesSync(await _render(108 * f, monochrome));
      }
    }
    if (sheet != null) {
      File(sheet).writeAsBytesSync(await _render(512, (c, px) {
        c.drawRect(Rect.fromLTWH(0, 0, px, px), Paint()..color = const Color(0xFF263238));
        // Legacy (left) and the adaptive icon under a squircle-ish mask (right).
        c.save();
        c.translate(16, 16);
        legacy(c, 224);
        c.restore();
        c.save();
        c.translate(272, 16);
        final mask = RRect.fromRectAndRadius(const Rect.fromLTWH(0, 0, 224, 224), const Radius.circular(70));
        c.clipRRect(mask);
        c.drawRect(const Rect.fromLTWH(0, 0, 224, 224), Paint()..color = bg);
        c.translate(-224 * 18 / 72, -224 * 18 / 72);
        foreground(c, 224 * 108 / 72);
        c.restore();
        // Small sizes as they appear in a launcher.
        for (final (i, s) in [48.0, 72.0, 96.0, 144.0].indexed) {
          c.save();
          c.translate(16 + i * 120.0, 300);
          legacy(c, s);
          c.restore();
        }
      }));
    }
  });
}
