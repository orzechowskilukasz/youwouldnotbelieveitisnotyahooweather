import 'dart:math';

import '../../domain/observation.dart';
import 'http_json.dart';

/// Current measured conditions from the nearest airport weather station
/// (METAR via aviationweather.gov — free, no key, worldwide).
class ObservationApi {
  ObservationApi(this._http);

  final JsonHttp _http;

  /// Search box half-size in degrees and the farthest station we accept.
  static const _box = 0.45;
  static const maxDistanceKm = 35.0;

  /// Raw METAR reports around the place (empty on any failure). The pick
  /// is made later, once the place's elevation is known from the forecast.
  Future<List<dynamic>> reportsNear(double lat, double lon) async {
    try {
      final lonBox = _box / max(0.2, cos(lat * pi / 180));
      final uri = Uri.https('aviationweather.gov', '/api/data/metar', {
        'bbox': [lat - _box, lon - lonBox, lat + _box, lon + lonBox].map((v) => v.toStringAsFixed(3)).join(','),
        'format': 'json',
      });
      final j = await _http.get(uri, timeout: const Duration(seconds: 10));
      return j is List ? j : const [];
    } catch (_) {
      return const [];
    }
  }

  /// Pure selection, exposed for tests: closest fresh report with a
  /// temperature from a station at a similar height to the place
  /// ([placeElevation], m; see [Observation.maxElevationDiff]).
  static Observation? pickNearest(List<dynamic> reports, double lat, double lon, DateTime nowUtc,
      {double? placeElevation}) {
    Observation? best;
    for (final r in reports.whereType<Map>()) {
      final t = (r['temp'] as num?)?.toDouble();
      final rl = (r['lat'] as num?)?.toDouble(), ro = (r['lon'] as num?)?.toDouble();
      final ts = (r['obsTime'] as num?)?.toInt();
      if (t == null || rl == null || ro == null || ts == null) continue;
      final time = DateTime.fromMillisecondsSinceEpoch(ts * 1000, isUtc: true);
      final o = Observation(
        station: (r['icaoId'] ?? '').toString(),
        timeUtc: time,
        distanceKm: distanceKm(lat, lon, rl, ro),
        temperature: t,
        dewpoint: (r['dewp'] as num?)?.toDouble(),
        windKmh: (r['wspd'] as num?) == null ? null : (r['wspd'] as num) * 1.852,
        windDirection: r['wdir'] is num ? (r['wdir'] as num).toInt() : null,
        pressure: (r['altim'] as num?)?.toDouble(),
        // "6+" (string) means ≥ 6 statute miles: leave it to the model.
        visibilityKm: r['visib'] is num ? (r['visib'] as num) * 1.609344 : null,
        elevation: (r['elev'] as num?)?.toDouble(),
      );
      if (o.distanceKm > maxDistanceKm || !o.isRecent(nowUtc) || !o.suitsElevation(placeElevation)) continue;
      if (best == null || o.distanceKm < best.distanceKm) best = o;
    }
    return best;
  }

  static double distanceKm(double lat1, double lon1, double lat2, double lon2) {
    const r = 6371.0;
    double rad(double d) => d * pi / 180;
    final dLat = rad(lat2 - lat1), dLon = rad(lon2 - lon1);
    final a = pow(sin(dLat / 2), 2) + cos(rad(lat1)) * cos(rad(lat2)) * pow(sin(dLon / 2), 2);
    return 2 * r * asin(sqrt(a));
  }
}
