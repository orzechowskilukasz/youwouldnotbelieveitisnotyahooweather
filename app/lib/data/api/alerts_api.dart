import '../../domain/alert.dart';
import '../../domain/location.dart';
import 'http_json.dart';
import '../../l10n/l10n.dart';

/// Official warnings: US National Weather Service for US places, MeteoAlarm
/// (EUMETNET, all European met services incl. IMGW) for European ones.
class AlertsApi {
  AlertsApi(this._http);

  final JsonHttp _http;

  static const _meteoAlarmCountries = {
    'AT': 'austria', 'BE': 'belgium', 'BA': 'bosnia-herzegovina', 'BG': 'bulgaria', 'HR': 'croatia',
    'CY': 'cyprus', 'CZ': 'czechia', 'DK': 'denmark', 'EE': 'estonia', 'FI': 'finland', 'FR': 'france',
    'DE': 'germany', 'GR': 'greece', 'HU': 'hungary', 'IS': 'iceland', 'IE': 'ireland', 'IL': 'israel',
    'IT': 'italy', 'LV': 'latvia', 'LT': 'lithuania', 'LU': 'luxembourg', 'MT': 'malta', 'MD': 'moldova',
    'ME': 'montenegro', 'NL': 'netherlands', 'MK': 'republic-of-north-macedonia', 'NO': 'norway',
    'PL': 'poland', 'PT': 'portugal', 'RO': 'romania', 'RS': 'serbia', 'SK': 'slovakia', 'SI': 'slovenia',
    'ES': 'spain', 'SE': 'sweden', 'CH': 'switzerland', 'UA': 'ukraine', 'GB': 'united-kingdom',
  };

  Future<List<WeatherAlert>> forPlace(Place p) async {
    final cc = p.countryCode?.toUpperCase();
    try {
      if (cc == 'US') return await _nws(p);
      final country = _meteoAlarmCountries[cc];
      if (country != null) return await _meteoAlarm(p, country);
    } catch (_) {
      // Alerts are optional; never fail the screen because of them.
    }
    return const [];
  }

  Future<List<WeatherAlert>> _nws(Place p) async {
    final uri = Uri.https('api.weather.gov', '/alerts/active', {
      'point': '${p.latitude.toStringAsFixed(4)},${p.longitude.toStringAsFixed(4)}',
    });
    final j = await _http.get(uri, headers: {'Accept': 'application/geo+json'}) as Map<String, dynamic>;
    return [
      for (final f in ((j['features'] as List?) ?? const []).cast<Map<String, dynamic>>())
        _fromCapProps((f['properties'] as Map).cast<String, dynamic>(), 'National Weather Service'),
    ];
  }

  WeatherAlert _fromCapProps(Map<String, dynamic> pr, String source) => WeatherAlert(
        id: (pr['id'] ?? pr['identifier'] ?? pr['headline']).toString(),
        event: (pr['event'] ?? '').toString(),
        headline: (pr['headline'] ?? pr['event'] ?? '').toString(),
        description: (pr['description'] ?? '').toString(),
        instruction: pr['instruction'] as String?,
        severity: severityFrom(pr['severity'] as String?),
        onset: DateTime.tryParse((pr['onset'] ?? pr['effective'] ?? '').toString()),
        expires: DateTime.tryParse((pr['ends'] ?? pr['expires'] ?? '').toString()),
        sent: DateTime.tryParse((pr['sent'] ?? '').toString()),
        area: pr['areaDesc'] as String?,
        source: source,
      );

  static AlertSeverity severityFrom(String? s) => switch (s?.toLowerCase()) {
        'minor' => AlertSeverity.minor,
        'moderate' => AlertSeverity.moderate,
        'severe' => AlertSeverity.severe,
        'extreme' => AlertSeverity.extreme,
        _ => AlertSeverity.unknown,
      };

  Future<List<WeatherAlert>> _meteoAlarm(Place p, String country) async {
    final uri = Uri.https('feeds.meteoalarm.org', '/api/v1/warnings/feeds-$country');
    final j = await _http.get(uri, timeout: const Duration(seconds: 30)) as Map<String, dynamic>;
    return parseMeteoAlarm(j, p, DateTime.now().toUtc());
  }

  /// Picks the warnings whose area names match the place (district/region).
  static List<WeatherAlert> parseMeteoAlarm(Map<String, dynamic> j, Place p, DateTime nowUtc) {
    final names = <String>{
      for (final n in [p.name, p.admin2, p.admin3])
        if (n != null && n.trim().length > 2) _norm(n),
    };
    final region = p.admin1 == null ? null : _norm(p.admin1!);
    final out = <String, WeatherAlert>{};
    for (final w in ((j['warnings'] as List?) ?? const []).cast<Map<String, dynamic>>()) {
      final alert = (w['alert'] as Map?)?.cast<String, dynamic>();
      if (alert == null) continue;
      final infos = ((alert['info'] as List?) ?? const []).cast<Map<String, dynamic>>();
      if (infos.isEmpty) continue;
      // Prefer the app's language, then English, then whatever is first.
      Map<String, dynamic> pick(String lang) =>
          infos.firstWhere((i) => (i['language'] as String? ?? '').toLowerCase().startsWith(lang), orElse: () => const {});
      var info = pick(appLanguage);
      if (info.isEmpty) info = pick('en');
      if (info.isEmpty) info = infos.first;
      final areas = ((info['area'] as List?) ?? const []).cast<Map<String, dynamic>>();
      final areaDescs = areas.map((a) => (a['areaDesc'] ?? '').toString()).toList();
      final matches = areaDescs.any((a) {
        final lower = a.toLowerCase();
        // Polish feed: "województwo małopolskie powiat Kraków" → match the district.
        final i = lower.lastIndexOf('powiat ');
        if (i < 0 && region != null && _norm(lower) == region) return true;
        final na = i >= 0 ? lower.substring(i + 7).trim() : _norm(a);
        return names.any((n) => na == n || na.contains(n) || (na.length > 3 && n.contains(na)));
      });
      if (!matches) continue;
      final expires = DateTime.tryParse((info['expires'] ?? '').toString());
      if (expires != null && expires.isBefore(nowUtc)) continue;
      final event = tidyTitle((info['event'] ?? '').toString());
      final a = WeatherAlert(
        id: (alert['identifier'] ?? event).toString(),
        event: event,
        headline: tidyTitle((info['headline'] ?? event).toString()),
        description: (info['description'] ?? '').toString(),
        instruction: info['instruction'] as String?,
        severity: severityFrom(info['severity'] as String?),
        onset: DateTime.tryParse((info['onset'] ?? info['effective'] ?? '').toString()),
        expires: expires,
        sent: DateTime.tryParse((alert['sent'] ?? '').toString()),
        area: areaDescs.join(', '),
        source: (info['senderName'] ?? 'MeteoAlarm').toString(),
      );
      out.putIfAbsent('${a.event}|${a.onset}', () => a);
    }
    return out.values.toList();
  }

  /// IMGW's titles glue the level to the phenomenon as "Żółty alert na
  /// gęsta mgła", which isn't grammatical; show "Żółty alert: gęsta mgła".
  static String tidyTitle(String s) {
    final m = RegExp(r'^\s*(\S+\s+alert)\s+na\s+(.+)$', caseSensitive: false).firstMatch(s);
    if (m == null) return s.trim();
    final what = m.group(2)!.trim();
    return '${m.group(1)}: ${what[0].toLowerCase()}${what.substring(1)}';
  }

  static String _norm(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r'^(powiat|miasto|county of|county|district|okres|kreis|landkreis|województwo)\s+'), '')
      .replaceAll(RegExp(r'\s+(county|powiat|district)$'), '')
      .trim();
}
