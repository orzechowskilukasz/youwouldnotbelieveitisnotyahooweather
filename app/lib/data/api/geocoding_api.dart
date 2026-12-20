import '../../domain/location.dart';
import 'http_json.dart';
import '../../l10n/l10n.dart';

/// City search (Open-Meteo geocoding) and reverse geocoding for the
/// device location (Nominatim / OpenStreetMap).
class GeocodingApi {
  GeocodingApi(this._http);

  final JsonHttp _http;

  Future<List<Place>> search(String query, {String? language}) async {
    final q = query.trim();
    if (q.length < 2) return const [];
    final uri = Uri.https('geocoding-api.open-meteo.com', '/v1/search', {
      'name': q,
      'count': '20',
      'language': language ?? appLanguage,
      'format': 'json',
    });
    final json = await _http.get(uri) as Map<String, dynamic>;
    final results = (json['results'] as List?) ?? const [];
    return [for (final r in results.cast<Map<String, dynamic>>()) placeFromGeocoding(r)];
  }

  static Place placeFromGeocoding(Map<String, dynamic> r) => Place(
        id: 'om:${r['id']}',
        name: r['name'] as String,
        latitude: (r['latitude'] as num).toDouble(),
        longitude: (r['longitude'] as num).toDouble(),
        admin1: shortAdmin(r['admin1'] as String?),
        admin2: r['admin2'] as String?,
        admin3: r['admin3'] as String?,
        countryCode: r['country_code'] as String?,
        country: r['country'] as String?,
      );

  /// "Województwo małopolskie" → "Małopolskie" (as in the original list).
  static String? shortAdmin(String? a) {
    if (a == null) return null;
    var s = a.replaceFirst(RegExp(r'^(Województwo|województwo)\s+'), '');
    if (s.isEmpty) return a;
    s = s[0].toUpperCase() + s.substring(1);
    return s;
  }

  Future<Place> reverse(double lat, double lon) async {
    try {
      final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
        'lat': lat.toStringAsFixed(5),
        'lon': lon.toStringAsFixed(5),
        'format': 'jsonv2',
        'zoom': '10',
        'accept-language': appLanguage,
      });
      final j = await _http.get(uri) as Map<String, dynamic>;
      final a = (j['address'] as Map?)?.cast<String, dynamic>() ?? const {};
      final name = (a['city'] ?? a['town'] ?? a['village'] ?? a['municipality'] ?? a['county'] ?? j['name'] ?? l10n.currentLocation) as String;
      return Place(
        id: Place.currentId,
        name: name,
        latitude: lat,
        longitude: lon,
        admin1: shortAdmin(a['state'] as String?),
        admin2: a['county'] as String?,
        admin3: a['municipality'] as String?,
        countryCode: (a['country_code'] as String?)?.toUpperCase(),
        country: a['country'] as String?,
        isCurrent: true,
      );
    } catch (_) {
      return Place(id: Place.currentId, name: l10n.currentLocation, latitude: lat, longitude: lon, isCurrent: true);
    }
  }
}
