import 'dart:convert';

import 'package:http/http.dart' as http;

/// Identifies the app to public APIs (OSM/Nominatim/NWS ask for one).
const userAgent = 'pl.piekielko.pogoda/1.0 (personal weather app)';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;
  @override
  String toString() => 'ApiException: $message';
}

/// Thin wrapper over [http.Client] that decodes JSON and maps errors.
class JsonHttp {
  JsonHttp(this._client);

  final http.Client _client;

  Future<dynamic> get(Uri uri, {Map<String, String>? headers, Duration timeout = const Duration(seconds: 20)}) async {
    final res = await _client
        .get(uri, headers: {'User-Agent': userAgent, 'Accept': 'application/json', ...?headers})
        .timeout(timeout);
    if (res.statusCode != 200) {
      throw ApiException('HTTP ${res.statusCode} for ${uri.host}${uri.path}');
    }
    return jsonDecode(utf8.decode(res.bodyBytes));
  }
}
