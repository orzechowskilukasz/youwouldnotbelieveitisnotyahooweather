import '../../domain/condition.dart';
import '../../domain/location.dart';
import '../../domain/weather.dart';
import 'http_json.dart';

/// Forecast + air quality from Open-Meteo (free, no API key).
class OpenMeteoApi {
  OpenMeteoApi(this._http);

  final JsonHttp _http;

  static const _current = 'temperature_2m,apparent_temperature,relative_humidity_2m,weather_code,is_day,'
      'wind_speed_10m,wind_direction_10m,pressure_msl,visibility,uv_index';
  static const _hourly = 'temperature_2m,weather_code,is_day,precipitation_probability,pressure_msl';
  static const _daily = 'weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max,'
      'sunrise,sunset,uv_index_max,wind_speed_10m_max,wind_gusts_10m_max,wind_direction_10m_dominant,precipitation_sum';

  Future<Forecast> forecast(Place place) async =>
      parseForecast(await forecastJson(place), DateTime.now().toUtc());

  /// Raw response (stored as-is by the repository for offline use).
  Future<Map<String, dynamic>> forecastJson(Place place) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': place.latitude.toStringAsFixed(4),
      'longitude': place.longitude.toStringAsFixed(4),
      'current': _current,
      'hourly': _hourly,
      'daily': _daily,
      'timezone': 'auto',
      'past_days': '1',
      'forecast_days': '11',
      'minutely_15': 'precipitation,snowfall',
      'past_minutely_15': '2',
      'forecast_minutely_15': '10',
    });
    return (await _http.get(uri) as Map).cast<String, dynamic>();
  }

  /// European AQI right now, or null when unavailable.
  Future<int?> europeanAqi(Place place) async {
    try {
      final uri = Uri.https('air-quality-api.open-meteo.com', '/v1/air-quality', {
        'latitude': place.latitude.toStringAsFixed(4),
        'longitude': place.longitude.toStringAsFixed(4),
        'current': 'european_aqi',
      });
      final json = await _http.get(uri) as Map<String, dynamic>;
      return (json['current']?['european_aqi'] as num?)?.round();
    } catch (_) {
      return null;
    }
  }

  /// Pure parsing, exposed for tests.
  static Forecast parseForecast(Map<String, dynamic> j, DateTime fetchedAtUtc, {int? aqi}) {
    final offset = Duration(seconds: (j['utc_offset_seconds'] as num).toInt());
    final c = j['current'] as Map<String, dynamic>;
    final h = j['hourly'] as Map<String, dynamic>;
    final d = j['daily'] as Map<String, dynamic>;

    double? n(dynamic v) => (v as num?)?.toDouble();

    final current = CurrentWeather(
      time: DateTime.parse(c['time'] as String),
      temperature: n(c['temperature_2m']) ?? 0,
      apparentTemperature: n(c['apparent_temperature']) ?? n(c['temperature_2m']) ?? 0,
      humidity: (c['relative_humidity_2m'] as num?)?.round() ?? 0,
      condition: Condition((c['weather_code'] as num?)?.toInt() ?? 3),
      isDay: (c['is_day'] as num?) == 1,
      windSpeed: n(c['wind_speed_10m']) ?? 0,
      windDirection: (c['wind_direction_10m'] as num?)?.round() ?? 0,
      pressure: n(c['pressure_msl']) ?? 0,
      visibilityKm: n(c['visibility']) == null ? null : n(c['visibility'])! / 1000,
      uvIndex: n(c['uv_index']),
    );

    final times = (h['time'] as List).cast<String>();
    final hourly = <HourlyPoint>[
      for (var i = 0; i < times.length; i++)
        if (h['temperature_2m'][i] != null)
          HourlyPoint(
            time: DateTime.parse(times[i]),
            temperature: n(h['temperature_2m'][i])!,
            condition: Condition((h['weather_code'][i] as num?)?.toInt() ?? 3),
            isDay: (h['is_day'][i] as num?) == 1,
            precipitationProbability: (h['precipitation_probability'][i] as num?)?.round(),
            pressure: n(h['pressure_msl'][i]),
          ),
    ];

    final localNow = fetchedAtUtc.add(offset);
    final today = DateTime(localNow.year, localNow.month, localNow.day);
    final dTimes = (d['time'] as List).cast<String>();
    DateTime? t(dynamic v) => v == null ? null : DateTime.parse(v as String);
    final daily = <DailyPoint>[
      for (var i = 0; i < dTimes.length; i++)
        if (!DateTime.parse(dTimes[i]).isBefore(today) && d['temperature_2m_max'][i] != null)
          DailyPoint(
            date: DateTime.parse(dTimes[i]),
            condition: Condition((d['weather_code'][i] as num?)?.toInt() ?? 3),
            max: n(d['temperature_2m_max'][i])!,
            min: n(d['temperature_2m_min'][i])!,
            precipitationProbability: (d['precipitation_probability_max'][i] as num?)?.round(),
            sunrise: t(d['sunrise'][i]),
            sunset: t(d['sunset'][i]),
            uvIndexMax: n(d['uv_index_max'][i]),
            windSpeedMax: n(d['wind_speed_10m_max'][i]),
            windGustsMax: n(d['wind_gusts_10m_max'][i]),
            windDirection: (d['wind_direction_10m_dominant'][i] as num?)?.round(),
            precipitationSum: n(d['precipitation_sum'][i]),
          ),
    ];

    return Forecast(
      current: current,
      hourly: hourly,
      daily: [for (final day in daily) day.copyWith(min: overnightLow(day.date, hourly))],
      nearTerm: parseNearTerm(j['minutely_15'] as Map<String, dynamic>?, hourly),
      utcOffset: offset,
      timezoneAbbreviation: tzAbbreviation(
        j['timezone'] as String? ?? '',
        j['timezone_abbreviation'] as String? ?? '',
        offset,
      ),
      fetchedAt: fetchedAtUtc,
      europeanAqi: aqi,
    );
  }

  /// The day's low as the classic app showed it: the coldest hour of the
  /// night that follows (19:00 → 07:00), not the calendar-day minimum.
  /// Null when the hourly data doesn't cover that night.
  static double? overnightLow(DateTime day, List<HourlyPoint> hourly) {
    final from = DateTime(day.year, day.month, day.day, 19);
    final to = from.add(const Duration(hours: 12));
    double? low;
    var n = 0;
    for (final h in hourly) {
      if (h.time.isBefore(from) || h.time.isAfter(to)) continue;
      n++;
      if (low == null || h.temperature < low) low = h.temperature;
    }
    return n >= 10 ? low : null;
  }

  /// 15-minute precipitation; the probability comes from the hourly series.
  static List<NearTermPoint> parseNearTerm(Map<String, dynamic>? m, List<HourlyPoint> hourly) {
    if (m == null || m['time'] is! List) return const [];
    final times = (m['time'] as List).cast<String>();
    final prec = (m['precipitation'] as List?) ?? const [];
    final snow = (m['snowfall'] as List?) ?? const [];
    final prob = {for (final h in hourly) h.time: h.precipitationProbability ?? 0};
    return [
      for (var i = 0; i < times.length; i++)
        () {
          final t = DateTime.parse(times[i]);
          final p = (i < prec.length ? prec[i] as num? : null)?.toDouble() ?? 0;
          final s = (i < snow.length ? snow[i] as num? : null)?.toDouble() ?? 0;
          var pr = prob[DateTime(t.year, t.month, t.day, t.hour)] ?? 0;
          // Measurable precipitation in the step but a low hourly figure:
          // the short-range model is the better guide.
          if (p >= 0.1 && pr < 30) pr = 30;
          return NearTermPoint(time: t, precipitation: p, snowfall: s, probability: pr);
        }(),
    ];
  }

  /// Open-Meteo gives "GMT+1" for many zones; the original showed "CET", "PST"...
  static String tzAbbreviation(String zone, String given, Duration offset, {DateTime? now}) {
    if (RegExp(r'^[A-Z]{2,5}$').hasMatch(given) && given != 'GMT' || zone == 'GMT' || zone == 'UTC') {
      return given;
    }
    final h = offset.inMinutes / 60;
    const west = {'Europe/London', 'Europe/Dublin', 'Europe/Lisbon', 'Atlantic/Canary', 'Atlantic/Madeira', 'Atlantic/Faroe'};
    const east = {
      'Europe/Helsinki', 'Europe/Kiev', 'Europe/Kyiv', 'Europe/Riga', 'Europe/Tallinn', 'Europe/Vilnius',
      'Europe/Athens', 'Europe/Bucharest', 'Europe/Sofia', 'Asia/Nicosia', 'Europe/Chisinau', 'Africa/Cairo',
    };
    if (zone.startsWith('Europe/') || zone.startsWith('Africa/') || zone.startsWith('Atlantic/')) {
      if (west.contains(zone)) {
        if (zone == 'Europe/London') return h == 0 ? 'GMT' : 'BST';
        if (zone == 'Europe/Dublin') return h == 0 ? 'GMT' : 'IST';
        return h == 0 ? 'WET' : 'WEST';
      }
      if (east.contains(zone)) return h == 2 ? 'EET' : 'EEST';
      if (zone == 'Europe/Moscow') return 'MSK';
      if (zone.startsWith('Europe/') && h == 1) return 'CET';
      if (zone.startsWith('Europe/') && h == 2) return 'CEST';
    }
    // North America (US/Canada): letter from the standard offset, S/D for DST.
    if (zone.startsWith('America/') || zone.startsWith('US/') || zone == 'Pacific/Honolulu' || zone.startsWith('Canada/')) {
      const std = {-600: 'H', -540: 'AK', -480: 'P', -420: 'M', -360: 'C', -300: 'E', -240: 'A', -210: 'N'};
      final noDst = {'America/Phoenix', 'Pacific/Honolulu', 'America/Regina', 'America/Puerto_Rico'};
      // Rough US/Canada DST window (2nd Sunday of March – 1st Sunday of November).
      final n = (now ?? DateTime.now().toUtc()).add(offset);
      final dst = !noDst.contains(zone) &&
          ((n.month > 3 && n.month < 11) || (n.month == 3 && n.day > 7) || (n.month == 11 && n.day < 7));
      final std0 = offset.inMinutes - (dst ? 60 : 0);
      final letter = std[std0];
      if (letter != null) return '$letter${dst ? 'DT' : 'ST'}';
    }
    if (given.isNotEmpty) return given;
    final sign = offset.isNegative ? '-' : '+';
    return 'GMT$sign${offset.inHours.abs()}';
  }
}
