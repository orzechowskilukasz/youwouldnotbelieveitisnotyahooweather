/// Small Open-Meteo-shaped response for Kraków (UTC+1), 2026-12-16.
Map<String, dynamic> forecastJson({int code = 3, int isDay = 1}) {
  final hours = [for (var d = 15; d <= 17; d++) for (var h = 0; h < 24; h++) '2026-12-${d}T${h.toString().padLeft(2, '0')}:00'];
  return {
    'utc_offset_seconds': 3600,
    'timezone': 'Europe/Warsaw',
    'timezone_abbreviation': 'GMT+1',
    'current': {
      'time': '2026-12-16T12:00',
      'temperature_2m': 1.4,
      'apparent_temperature': -2.6,
      'relative_humidity_2m': 91,
      'weather_code': code,
      'is_day': isDay,
      'wind_speed_10m': 12.0,
      'wind_direction_10m': 225,
      'pressure_msl': 1021.4,
      'visibility': 2400.0,
      'uv_index': 0.4,
    },
    'hourly': {
      'time': hours,
      'temperature_2m': [for (var i = 0; i < hours.length; i++) i == 5 ? null : i / 10],
      'weather_code': [for (final _ in hours) 3],
      'is_day': [for (var i = 0; i < hours.length; i++) (i % 24 >= 8 && i % 24 < 16) ? 1 : 0],
      'precipitation_probability': [for (var i = 0; i < hours.length; i++) i % 24],
      'pressure_msl': [for (final _ in hours) 1020.0],
    },
    'daily': {
      'time': ['2026-12-15', '2026-12-16', '2026-12-17'],
      'weather_code': [61, 3, 71],
      'temperature_2m_max': [4.0, 6.2, 3.0],
      'temperature_2m_min': [0.0, 1.1, -1.4],
      'precipitation_probability_max': [80, 97, 10],
      'sunrise': ['2026-12-15T07:31', '2026-12-16T07:32', '2026-12-17T07:33'],
      'sunset': ['2026-12-15T15:41', '2026-12-16T15:41', '2026-12-17T15:42'],
      'uv_index_max': [0.5, 0.6, 0.5],
      'wind_speed_10m_max': [20.0, 18.0, 10.0],
      'wind_gusts_10m_max': [40.0, 35.0, 20.0],
      'wind_direction_10m_dominant': [200, 225, 270],
      'precipitation_sum': [3.0, 1.2, 0.0],
    },
  };
}
