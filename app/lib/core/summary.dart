import '../domain/condition.dart';
import '../domain/weather.dart';
import '../l10n/l10n.dart';
import 'units.dart';

/// Builds the "Dziś w ciągu dnia … / Dziś w nocy …" text of the Details
/// card from the forecast.
String todaySummary(Forecast f, Units u) {
  final now = f.localNow();
  final today = f.today;
  final tomorrow = f.daily.length > 1 ? f.daily[1] : null;
  final hours = f.hourly;

  List<HourlyPoint> between(DateTime a, DateTime b) =>
      hours.where((h) => !h.time.isBefore(a) && h.time.isBefore(b)).toList();

  final d0 = DateTime(today.date.year, today.date.month, today.date.day);
  final dayHours = between(d0.add(const Duration(hours: 7)), d0.add(const Duration(hours: 19)));
  final nightHours = between(d0.add(const Duration(hours: 19)), d0.add(const Duration(hours: 31)));

  int dominant(List<HourlyPoint> hs, int fallback) {
    if (hs.isEmpty) return fallback;
    // Precipitation wins if it shows up for 3+ hours; otherwise most common code.
    final wet = hs.where((h) => h.condition.isPrecipitation).toList();
    final pool = wet.length >= 3 ? wet : hs;
    final counts = <int, int>{};
    for (final h in pool) {
      counts[h.condition.code] = (counts[h.condition.code] ?? 0) + 1;
    }
    return (counts.entries.toList()..sort((a, b) => b.value.compareTo(a.value))).first.key;
  }

  String windPhrase(double? max, int? dir) {
    if (max == null) return '';
    if (max < 8) return l10n.summaryWindLight;
    final lo = u.speed(max * 0.6), hi = u.speed(max);
    return dir == null
        ? l10n.summaryWind(lo, hi, u.speedUnit)
        : l10n.summaryWindFrom(compass(dir), lo, hi, u.speedUnit);
  }

  final parts = <String>[];
  final dayCode = dominant(dayHours, today.condition.code);
  final dayText = Condition(dayCode).summaryPhrase(isDay: true);
  if (now.hour < 19) {
    final p = today.precipitationProbability;
    final rain = p != null && p >= 30 ? ' ${l10n.summaryPop(p)}' : '';
    final high = l10n.summaryHigh('${u.deg(today.max)}${u.imperial ? 'F' : 'C'}');
    parts.add('${l10n.todayForecast(dayText)}, $high. '
        '${windPhrase(today.windSpeedMax, today.windDirection)}$rain');
  }
  final nightCode = dominant(nightHours, today.condition.code);
  final nightMin = tomorrow?.min ?? today.min;
  final low = l10n.summaryLow('${u.deg(nightMin)}${u.imperial ? 'F' : 'C'}');
  parts.add('${l10n.tonightForecast(Condition(nightCode).summaryPhrase(isDay: false))}. $low.');
  return parts.join('\n\n');
}
