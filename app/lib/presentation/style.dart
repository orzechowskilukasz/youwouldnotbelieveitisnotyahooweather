import 'package:material_ui/material_ui.dart';

/// Visual constants measured from Yahoo Weather 1.64.1 (dp / sp).
abstract final class S {
  static const font = 'Figtree';

  // Colors
  static const moduleBg = Color(0x33000000);
  static const forecastGray = Color(0x88FFFFFF);
  static const lowBlue = Color(0xFF9BD1FF);
  static const flickrAttribution = Color(0xFFDCDCDC);
  static const alertRed = Color(0xCC800400);
  static const utilBg = Color(0xFF272627); // settings / menu screens
  static const utilBar = Color(0xFF1E1E1F);
  static const toggleBlue = Color(0xFF3A8EE6);
  static const linkBlue = Color(0xFF3FA9F5);
  static const textShadow = [Shadow(color: Color(0xBE000000), offset: Offset(1, 1), blurRadius: 1.5)];

  // Sizes
  static const textLg = 19.0;
  static const textMd = 13.0;
  static const textSm = 9.0;
  static const tempXl = 127.0;
  static const padSm = 12.0;
  static const topBar = 60.0;
  static const hourlyW = 48.0;
  static const hourlyH = 69.0;
  static const hourlyIcon = 29.0;
  static const dailyH = 43.0;
  static const moduleGap = 12.0;
  static const sideMargin = 12.0;

  static TextStyle lg({Color color = Colors.white, FontWeight w = FontWeight.w400, bool shadow = false}) =>
      TextStyle(fontFamily: font, fontSize: textLg, color: color, fontWeight: w, height: 1.2, shadows: shadow ? textShadow : null);

  static TextStyle md({Color color = Colors.white, FontWeight w = FontWeight.w400, bool shadow = false}) =>
      TextStyle(fontFamily: font, fontSize: textMd, color: color, fontWeight: w, height: 1.25, shadows: shadow ? textShadow : null);
}
