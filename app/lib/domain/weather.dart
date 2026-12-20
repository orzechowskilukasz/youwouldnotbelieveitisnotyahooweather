import 'dart:math';

import 'condition.dart';
import 'observation.dart';

/// All values are stored in metric units (°C, km/h, km, hPa, mm);
/// conversion happens in the presentation layer (see `Units`).
class CurrentWeather {
  const CurrentWeather({
    required this.time,
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.condition,
    required this.isDay,
    required this.windSpeed,
    required this.windDirection,
    required this.pressure,
    required this.visibilityKm,
    required this.uvIndex,
  });

  final DateTime time; // location-local wall time
  final double temperature;
  final double apparentTemperature;
  final int humidity;
  final Condition condition;
  final bool isDay;
  final double windSpeed;
  final int windDirection;
  final double pressure;
  final double? visibilityKm;
  final double? uvIndex;

  /// Wind chill (Environment Canada / NWS formula), only where it applies:
  /// at or below 10 °C with a wind of at least 4.8 km/h.
  double? get windChill {
    if (temperature > 10 || windSpeed < 4.8) return null;
    final v = pow(windSpeed, 0.16);
    return 13.12 + 0.6215 * temperature - 11.37 * v + 0.3965 * temperature * v;
  }

  /// The wind chill worth a "Chłodny wiatr" badge: when it is more than 10 °F (5.6 °C) below the
  /// temperature.
  double? get notableWindChill {
    final w = windChill;
    return w != null && temperature - w > 10 / 1.8 ? w : null;
  }

  CurrentWeather copyWith({
    double? temperature,
    double? apparentTemperature,
    int? humidity,
    double? windSpeed,
    int? windDirection,
    double? pressure,
    double? visibilityKm,
  }) =>
      CurrentWeather(
        time: time,
        temperature: temperature ?? this.temperature,
        apparentTemperature: apparentTemperature ?? this.apparentTemperature,
        humidity: humidity ?? this.humidity,
        condition: condition,
        isDay: isDay,
        windSpeed: windSpeed ?? this.windSpeed,
        windDirection: windDirection ?? this.windDirection,
        pressure: pressure ?? this.pressure,
        visibilityKm: visibilityKm ?? this.visibilityKm,
        uvIndex: uvIndex,
      );
}

class HourlyPoint {
  const HourlyPoint({
    required this.time,
    required this.temperature,
    required this.condition,
    required this.isDay,
    required this.precipitationProbability,
    required this.pressure,
  });

  final DateTime time;
  final double temperature;
  final Condition condition;
  final bool isDay;
  final int? precipitationProbability;
  final double? pressure;
}

class DailyPoint {
  const DailyPoint({
    required this.date,
    required this.condition,
    required this.max,
    required this.min,
    required this.precipitationProbability,
    required this.sunrise,
    required this.sunset,
    required this.uvIndexMax,
    required this.windSpeedMax,
    required this.windGustsMax,
    required this.windDirection,
    required this.precipitationSum,
  });

  final DateTime date;
  final Condition condition;
  final double max;
  final double min;
  final int? precipitationProbability;
  final DateTime? sunrise;
  final DateTime? sunset;
  final double? uvIndexMax;
  final double? windSpeedMax;
  final double? windGustsMax;
  final int? windDirection;
  final double? precipitationSum;

  DailyPoint copyWith({double? max, double? min}) => DailyPoint(
        date: date,
        condition: condition,
        max: max ?? this.max,
        min: min ?? this.min,
        precipitationProbability: precipitationProbability,
        sunrise: sunrise,
        sunset: sunset,
        uvIndexMax: uvIndexMax,
        windSpeedMax: windSpeedMax,
        windGustsMax: windGustsMax,
        windDirection: windDirection,
        precipitationSum: precipitationSum,
      );
}

/// One 15-minute step of the short-term precipitation forecast.
class NearTermPoint {
  const NearTermPoint({
    required this.time,
    required this.precipitation,
    required this.snowfall,
    required this.probability,
  });

  final DateTime time; // location-local wall time
  final double precipitation; // mm in the 15 minutes
  final double snowfall; // cm
  final int probability; // %
}

enum PressureTrend { rising, falling, steady }

class Forecast {
  const Forecast({
    required this.current,
    required this.hourly,
    required this.daily,
    required this.utcOffset,
    required this.timezoneAbbreviation,
    required this.fetchedAt,
    this.europeanAqi,
    this.nearTerm = const [],
    this.observation,
  });

  final CurrentWeather current;

  /// Full hourly series (past day included, for trends).
  final List<HourlyPoint> hourly;
  final List<DailyPoint> daily;
  final Duration utcOffset;
  final String timezoneAbbreviation;
  final DateTime fetchedAt;
  final int? europeanAqi;

  /// Next ~2 hours in 15-minute steps (starts a little in the past).
  final List<NearTermPoint> nearTerm;

  /// The station report the "now" values come from, if one was used.
  final Observation? observation;

  /// Replaces the model's "now" values with a measured report, as the
  /// classic app showed observations. Feels-like keeps the model's
  /// difference to the air temperature; today's high is never below now.
  Forecast withObservation(Observation o) {
    final c = current;
    final now = c.copyWith(
      temperature: o.temperature,
      apparentTemperature: c.apparentTemperature + (o.temperature - c.temperature),
      humidity: o.humidity,
      windSpeed: o.windKmh,
      windDirection: o.windDirection,
      pressure: o.pressure,
      visibilityKm: o.visibilityKm,
    );
    final days = [...daily];
    if (days.isNotEmpty) days[0] = days[0].copyWith(max: max(days[0].max, o.temperature));
    return Forecast(
      current: now,
      hourly: hourly,
      daily: days,
      utcOffset: utcOffset,
      timezoneAbbreviation: timezoneAbbreviation,
      fetchedAt: fetchedAt,
      europeanAqi: europeanAqi,
      nearTerm: nearTerm,
      observation: o,
    );
  }

  /// Wall-clock time at the location right now.
  DateTime localNow([DateTime? utcNow]) {
    final u = (utcNow ?? DateTime.now().toUtc());
    final l = u.add(utcOffset);
    return DateTime(l.year, l.month, l.day, l.hour, l.minute, l.second);
  }

  DailyPoint get today => daily.first;

  /// Hours from the current hour onwards.
  List<HourlyPoint> upcomingHours({int count = 24, DateTime? now}) {
    final n = now ?? localNow();
    final start = DateTime(n.year, n.month, n.day, n.hour);
    return hourly.where((h) => !h.time.isBefore(start)).take(count).toList();
  }

  /// Compares pressure now with three hours earlier (≥1 hPa = trend).
  PressureTrend pressureTrend({DateTime? now}) {
    final n = now ?? localNow();
    final start = DateTime(n.year, n.month, n.day, n.hour);
    final i = hourly.indexWhere((h) => h.time == start);
    if (i < 3) return PressureTrend.steady;
    final a = hourly[i - 3].pressure;
    final b = hourly[i].pressure;
    if (a == null || b == null) return PressureTrend.steady;
    if (b - a >= 1) return PressureTrend.rising;
    if (a - b >= 1) return PressureTrend.falling;
    return PressureTrend.steady;
  }
}
