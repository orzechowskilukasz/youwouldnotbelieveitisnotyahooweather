import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:intl/intl.dart';

import '../domain/settings.dart';
import '../l10n/l10n.dart';

/// Converts metric values for display. °F pairs with mph/mi/inHg like the
/// original app; °C with km/h, km and mBar.
class Units {
  const Units(this.unit);

  final TempUnit unit;

  bool get imperial => unit == TempUnit.fahrenheit;

  int temp(double c) => (imperial ? c * 9 / 5 + 32 : c).round();
  String deg(double c) => '${temp(c)}°';

  int speed(double kmh) => (imperial ? kmh / 1.609344 : kmh).round();
  String get speedUnit => imperial ? 'mph' : 'km/h';

  String distance(double? km) {
    if (km == null) return '--';
    final v = imperial ? km / 1.609344 : km;
    final n = v >= 10 ? v.round().toString() : v.toStringAsFixed(v < 1 && v > 0 ? 1 : 0);
    return '${n.replaceAll('.', decimalSeparator)} ${imperial ? 'mi' : 'km'}';
  }

  String pressureValue(double hPa) =>
      imperial ? (hPa * 0.0295299830714).toStringAsFixed(2).replaceAll('.', decimalSeparator) : hPa.round().toString();
  String get pressureUnit => imperial ? 'inHg' : 'mBar';
}

/// 16-point compass, letters as in the original ("NE", "SSW").
String compass(int degrees) {
  const pts = ['N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE', 'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW'];
  return pts[((degrees % 360) / 22.5).round() % 16];
}

String uvDescription(double uv) {
  if (uv < 3) return l10n.uvLow;
  if (uv < 6) return l10n.uvModerate;
  if (uv < 8) return l10n.uvHigh;
  if (uv < 11) return l10n.uvVeryHigh;
  return l10n.uvExtreme;
}

/// European AQI bands (EEA).
String aqiDescription(int aqi) {
  if (aqi <= 20) return l10n.aqiGood;
  if (aqi <= 40) return l10n.aqiFair;
  if (aqi <= 60) return l10n.aqiModerate;
  if (aqi <= 80) return l10n.aqiPoor;
  if (aqi <= 100) return l10n.aqiVeryPoor;
  return l10n.aqiExtremelyPoor;
}

/// Full weekday name in the current language ("poniedziałek", "Monday").
String weekdayName(DateTime d) => DateFormat.EEEE().format(d);

/// Short weekday for the widgets ("pon", "Mon").
String weekdayShort(DateTime d) => DateFormat.E().format(d).replaceAll('.', '');

/// Whether times use the 24-hour clock: the device setting (which follows
/// the language unless changed).
bool get use24h => WidgetsBinding.instance.platformDispatcher.alwaysUse24HourFormat;

/// "07:05", or "7:05 AM" on a 12-hour device.
String hhmm(DateTime t) => use24h
    ? '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}'
    : DateFormat.jm().format(t);

/// Hour of the hourly forecast: "07:00", or "7 AM" on a 12-hour device.
String hourLabel(DateTime t) => use24h ? hhmm(t) : DateFormat.j().format(t);

/// "11:27" style without leading zero for the hour, as the header clock.
String hmm(DateTime t) => use24h ? '${t.hour}:${t.minute.toString().padLeft(2, '0')}' : DateFormat.jm().format(t);
