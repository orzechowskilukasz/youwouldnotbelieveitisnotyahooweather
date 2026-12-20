import 'dart:math';

import '../../domain/location.dart';
import '../../domain/photo.dart';
import 'http_json.dart';

/// What the background photo should show.
class PhotoQuery {
  const PhotoQuery({
    required this.place,
    required this.weatherWords,
    required this.season,
    required this.daypart,
  });

  final Place place;

  /// e.g. ['snow', 'winter'] — first word is the main search term.
  final List<String> weatherWords;

  /// 'winter' | 'spring' | 'summer' | 'autumn'
  final String season;

  /// 'day' | 'night' | 'dusk'
  final String daypart;

  /// Cache key: same place, weather class and part of day reuse one photo.
  String get key => '${place.id}|${weatherWords.first}|$season|$daypart';
}

/// A photo candidate with the text we can match against.
class PhotoCandidate {
  PhotoCandidate({
    required this.photo,
    required this.text,
    required this.width,
    required this.height,
  });

  final BackgroundPhoto photo;
  final String text; // lower-case title + tags
  final int width;
  final int height;
}

/// Finds free photos of a place: Openverse (Creative Commons photos, mostly
/// from Flickr), the Flickr public tag feed, and Wikimedia Commons photos
/// taken near the coordinates. No API keys needed.
class PhotoApi {
  PhotoApi(this._http);

  final JsonHttp _http;

  static const nightWords = ['night', 'noc', 'nocą', 'nocy', 'evening', 'wieczór', 'lights', 'illuminated'];
  static const duskWords = ['sunset', 'zachód', 'dusk', 'twilight', 'golden hour', 'sunrise', 'wschód'];

  static const seasonWords = {
    'winter': ['winter', 'zima', 'zimą', 'december', 'january', 'february', 'christmas'],
    'spring': ['spring', 'wiosna', 'march', 'april', 'may', 'blossom'],
    'summer': ['summer', 'lato', 'june', 'july', 'august'],
    'autumn': ['autumn', 'fall', 'jesień', 'september', 'october', 'november', 'leaves'],
  };

  static const _avoid = ['portrait', 'selfie', 'food', 'interior', 'inside', 'museum', 'concert', 'party', 'wedding',
    'indoor', 'map', 'logo', 'poster', 'screenshot', 'document', 'drawing', 'painting', 'people', 'person', 'cat', 'dog'];

  Future<List<PhotoCandidate>> openverse(String q, {bool tall = false}) async {
    final uri = Uri.https('api.openverse.org', '/v1/images/', {
      'q': q,
      'page_size': '20',
      'source': 'flickr',
      'mature': 'false',
      if (tall) 'aspect_ratio': 'tall',
    });
    final j = await _http.get(uri) as Map<String, dynamic>;
    final out = <PhotoCandidate>[];
    for (final r in ((j['results'] as List?) ?? const []).cast<Map<String, dynamic>>()) {
      final url = r['url'] as String?;
      if (url == null) continue;
      final tags = ((r['tags'] as List?) ?? const []).map((t) => (t as Map)['name'].toString());
      final lic = r['license'] as String?;
      out.add(PhotoCandidate(
        photo: BackgroundPhoto(
          url: url,
          author: (r['creator'] as String?)?.trim().isNotEmpty == true ? r['creator'] as String : 'nieznany',
          source: 'flickr',
          pageUrl: r['foreign_landing_url'] as String?,
          license: lic == null ? null : 'CC ${lic.toUpperCase()} ${r['license_version'] ?? ''}'.trim(),
          query: q,
        ),
        text: '${r['title'] ?? ''} ${tags.join(' ')}'.toLowerCase(),
        width: (r['width'] as num?)?.toInt() ?? 0,
        height: (r['height'] as num?)?.toInt() ?? 0,
      ));
    }
    return out;
  }

  Future<List<PhotoCandidate>> flickrFeed(List<String> tags) async {
    final uri = Uri.https('api.flickr.com', '/services/feeds/photos_public.gne', {
      'tags': tags.join(','),
      'tagmode': 'all',
      'format': 'json',
      'nojsoncallback': '1',
    });
    final j = await _http.get(uri) as Map<String, dynamic>;
    final out = <PhotoCandidate>[];
    for (final i in ((j['items'] as List?) ?? const []).cast<Map<String, dynamic>>()) {
      final m = (i['media'] as Map?)?['m'] as String?;
      if (m == null) continue;
      final authorRaw = i['author'] as String? ?? '';
      final author = RegExp(r'\("(.+)"\)').firstMatch(authorRaw)?.group(1) ?? 'nieznany';
      out.add(PhotoCandidate(
        photo: BackgroundPhoto(
          url: m.replaceFirst('_m.', '_b.'),
          author: author,
          source: 'flickr',
          pageUrl: i['link'] as String?,
          query: tags.join(','),
        ),
        text: '${i['title'] ?? ''} ${i['tags'] ?? ''}'.toLowerCase(),
        width: 1024,
        height: 768,
      ));
    }
    return out;
  }

  Future<List<PhotoCandidate>> wikimediaNear(Place p) async {
    final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
      'action': 'query',
      'generator': 'geosearch',
      'ggscoord': '${p.latitude}|${p.longitude}',
      'ggsradius': '10000',
      'ggsnamespace': '6',
      'ggslimit': '50',
      'prop': 'imageinfo',
      'iiprop': 'url|extmetadata|size',
      'iiurlwidth': '1600',
      'iiextmetadatafilter': 'Artist|LicenseShortName|DateTimeOriginal|ImageDescription|Categories',
      'format': 'json',
    });
    final j = await _http.get(uri) as Map<String, dynamic>;
    final pages = ((j['query'] as Map?)?['pages'] as Map?)?.values ?? const [];
    final out = <PhotoCandidate>[];
    for (final pg in pages.cast<Map<String, dynamic>>()) {
      final title = pg['title'] as String? ?? '';
      if (!RegExp(r'\.(jpe?g)$', caseSensitive: false).hasMatch(title)) continue;
      final ii = ((pg['imageinfo'] as List?) ?? const []).cast<Map<String, dynamic>>().firstOrNull;
      if (ii == null) continue;
      final meta = (ii['extmetadata'] as Map?)?.cast<String, dynamic>() ?? const {};
      String mv(String k) => ((meta[k] as Map?)?['value'] ?? '').toString();
      final artist = mv('Artist').replaceAll(RegExp(r'<[^>]*>'), '').trim();
      out.add(PhotoCandidate(
        photo: BackgroundPhoto(
          url: (ii['thumburl'] ?? ii['url']) as String,
          author: artist.isEmpty ? 'nieznany' : artist,
          source: 'wikimedia',
          pageUrl: ii['descriptionurl'] as String?,
          license: mv('LicenseShortName'),
          query: 'geo',
        ),
        text: '$title ${mv('ImageDescription')} ${mv('Categories')} ${_monthWord(mv('DateTimeOriginal'))}'
            .toLowerCase()
            .replaceAll(RegExp(r'<[^>]*>'), ' '),
        width: (ii['width'] as num?)?.toInt() ?? 0,
        height: (ii['height'] as num?)?.toInt() ?? 0,
      ));
    }
    return out;
  }

  static String _monthWord(String date) {
    final m = RegExp(r'\d{4}[-:](\d{2})').firstMatch(date);
    if (m == null) return '';
    const names = ['january', 'february', 'march', 'april', 'may', 'june', 'july', 'august', 'september',
      'october', 'november', 'december'];
    final i = int.tryParse(m.group(1)!) ?? 0;
    return i >= 1 && i <= 12 ? names[i - 1] : '';
  }

  /// Higher = better fit for the requested weather, season and time of day.
  static double score(PhotoCandidate c, PhotoQuery q) {
    final t = c.text;
    bool any(Iterable<String> ws) => ws.any((w) => t.contains(w));
    var s = 0.0;
    final city = _fold(q.place.name.toLowerCase());
    if (_fold(t).contains(city)) s += 2;
    if (t.contains(q.weatherWords.first)) s += 4;
    if (q.weatherWords.skip(1).any(t.contains)) s += 2;
    final night = any(nightWords);
    final dusk = any(duskWords);
    switch (q.daypart) {
      case 'night':
        s += night ? 3 : -2;
      case 'dusk':
        s += dusk ? 3 : (night ? 1 : 0);
      default:
        s += night ? -3 : 0;
    }
    final sw = seasonWords[q.season]!;
    if (any(sw)) s += 2;
    for (final other in seasonWords.entries) {
      if (other.key != q.season && any(other.value.take(2))) s -= 2;
    }
    // Weather mismatch: snowy photo on a summer day etc.
    if (q.weatherWords.first != 'snow' && any(['snow', 'śnieg'])) s -= 3;
    if (q.weatherWords.first == 'sunny' && any(['rain', 'fog', 'mist', 'storm'])) s -= 2;
    if (any(_avoid)) s -= 3;
    // Prefer sharper photos: the phone screen is ~2400 px tall.
    final long = max(c.width, c.height);
    if (long < 700) {
      s -= 4;
    } else if (long < 1100) {
      s -= 1;
    } else if (long >= 2000) {
      s += 2;
    } else if (long >= 1500) {
      s += 1;
    }
    if (c.height > c.width) s += 1; // portrait suits the phone better
    return s;
  }

  static String _fold(String s) {
    const from = 'ąćęłńóśźżäöüéèáàíñçøåšžčřýúůěťď';
    const to = 'acelnoszzaoueeaaincoaszcryuuetd';
    final b = StringBuffer();
    for (final ch in s.split('')) {
      final i = from.indexOf(ch);
      b.write(i >= 0 ? to[i] : ch);
    }
    return b.toString();
  }

  /// Runs the searches from most to least specific and returns the good
  /// matches, best first (at most [limit]). The caller cycles through them,
  /// so every refresh can show a different photo, as the classic app did.
  Future<List<BackgroundPhoto>> findAll(PhotoQuery q, {int limit = 8}) async {
    final city = q.place.name;
    final main = q.weatherWords.first;
    final timeWord = switch (q.daypart) { 'night' => 'night', 'dusk' => 'sunset', _ => '' };
    final attempts = <Future<List<PhotoCandidate>> Function()>[
      () => openverse('$city $main $timeWord'.trim()),
      () => openverse('$city ${q.season} $timeWord'.trim()),
      () => openverse('$city $main'),
      () => flickrFeed([_fold(city.toLowerCase()).replaceAll(' ', ''), main]),
      () => openverse(timeWord.isEmpty ? city : '$city $timeWord'),
      () => wikimediaNear(q.place),
    ];
    final pool = <String, PhotoCandidate>{};
    for (final a in attempts) {
      try {
        for (final c in await a()) {
          pool.putIfAbsent(c.photo.url, () => c);
        }
      } catch (_) {
        // try the next source
      }
      final good = pool.values.where((c) => score(c, q) >= 6).toList();
      if (good.length >= limit) break;
    }
    if (pool.isEmpty) return const [];
    final ranked = pool.values.toList()..sort((a, b) => score(b, q).compareTo(score(a, q)));
    // Keep the clearly fitting ones; never fewer than three to rotate through.
    final best = score(ranked.first, q);
    final keep = ranked.where((c) => score(c, q) >= min(6, best - 3)).take(limit).toList();
    final list = keep.length >= 3 ? keep : ranked.take(min(3, ranked.length)).toList();
    return [for (final c in list) c.photo];
  }
}
