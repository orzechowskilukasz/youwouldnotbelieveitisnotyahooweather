import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/location.dart';
import '../../domain/observation.dart';
import '../../domain/weather.dart';
import '../api/observation_api.dart';
import '../api/open_meteo_api.dart';

/// Forecast for a place, with an on-disk copy so the app opens instantly
/// (and works offline) with the last known data. "Now" values come from
/// the nearest station report when there is a recent one.
class WeatherRepository {
  WeatherRepository(this._api, this._prefs, [this._obs]);

  final OpenMeteoApi _api;
  final SharedPreferences _prefs;
  final ObservationApi? _obs;

  static const maxAge = Duration(minutes: 15);

  String _key(Place p) => 'wx:${p.id}:${p.latitude.toStringAsFixed(2)},${p.longitude.toStringAsFixed(2)}';

  /// Last stored forecast, if any (may be stale).
  Forecast? cached(Place p) {
    final raw = _prefs.getString(_key(p));
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final f = OpenMeteoApi.parseForecast(
        (j['data'] as Map).cast<String, dynamic>(),
        DateTime.parse(j['at'] as String),
        aqi: j['aqi'] as int?,
      );
      final data = (j['data'] as Map).cast<String, dynamic>();
      return _withObs(
        f,
        j['obs'] == null ? null : Observation.fromJson((j['obs'] as Map).cast<String, dynamic>()),
        (data['elevation'] as num?)?.toDouble(),
      );
    } catch (_) {
      return null;
    }
  }

  bool isFresh(Forecast f) => DateTime.now().toUtc().difference(f.fetchedAt) < maxAge;

  Future<Forecast> fetch(Place p) async {
    final results = await Future.wait<Object?>([
      _api.forecastJson(p),
      _api.europeanAqi(p),
      _obs?.reportsNear(p.latitude, p.longitude) ?? Future<List<dynamic>>.value(const []),
    ]);
    final data = results[0] as Map<String, dynamic>;
    final aqi = results[1] as int?;
    final now = DateTime.now().toUtc();
    // Open-Meteo's "elevation" is the terrain height at the place, which its
    // own temperatures are corrected to.
    final elevation = (data['elevation'] as num?)?.toDouble();
    final obs = ObservationApi.pickNearest(results[2] as List<dynamic>, p.latitude, p.longitude, now,
        placeElevation: elevation);
    await _prefs.setString(
      _key(p),
      jsonEncode({'at': now.toIso8601String(), 'aqi': aqi, 'obs': obs?.toJson(), 'data': data}),
    );
    return _withObs(OpenMeteoApi.parseForecast(data, now, aqi: aqi), obs, elevation);
  }

  /// Applies the report only while it is still a fair picture of "now".
  /// (The elevation check also covers forecasts stored before it existed.)
  static Forecast _withObs(Forecast f, Observation? o, double? placeElevation) =>
      o != null && o.isRecent(DateTime.now().toUtc()) && o.suitsElevation(placeElevation) ? f.withObservation(o) : f;

  Future<void> forget(Place p) => _prefs.remove(_key(p));
}
