import 'dart:convert';
import 'dart:math';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/condition.dart';
import '../../domain/location.dart';
import '../../domain/photo.dart';
import '../../domain/settings.dart';
import '../../domain/weather.dart';
import '../api/photo_api.dart';

/// Chooses a background photo that matches the place, the weather, the
/// season and the time of day; remembers the choice so the background
/// doesn't change on every refresh, and respects the mobile data limit.
class PhotoRepository {
  PhotoRepository(this._api, this._prefs, this._connectivity);

  final PhotoApi _api;
  final SharedPreferences _prefs;
  final Connectivity _connectivity;

  static const keepFor = Duration(days: 3);
  static const approxPhotoKb = 350;

  static PhotoQuery queryFor(Place place, Forecast f) {
    final now = f.localNow();
    final today = f.today;
    final mood = f.current.condition.mood;
    final words = switch (mood) {
      PhotoMood.clear => ['sunny', 'blue sky', 'sun'],
      PhotoMood.cloudy => ['clouds', 'cloudy', 'overcast'],
      PhotoMood.fog => ['fog', 'mist', 'foggy'],
      PhotoMood.rain => ['rain', 'rainy', 'umbrella'],
      PhotoMood.snow => ['snow', 'winter', 'snowy'],
      PhotoMood.storm => ['storm', 'lightning', 'thunderstorm'],
    };
    var daypart = f.current.isDay ? 'day' : 'night';
    final ss = today.sunset, sr = today.sunrise;
    bool near(DateTime? t) => t != null && now.difference(t).inMinutes.abs() <= 50;
    if (near(ss) || near(sr)) daypart = 'dusk';
    // At night the weather word matters less than the darkness; clear nights
    // look best as plain night shots.
    final w = daypart == 'night' && mood == PhotoMood.clear ? ['night', 'lights', 'evening'] : words;
    return PhotoQuery(place: place, weatherWords: w, season: seasonFor(now, place.latitude), daypart: daypart);
  }

  static String seasonFor(DateTime d, double latitude) {
    var m = d.month;
    if (latitude < 0) m = (m + 5) % 12 + 1; // southern hemisphere
    return switch (m) {
      12 || 1 || 2 => 'winter',
      3 || 4 || 5 => 'spring',
      6 || 7 || 8 => 'summer',
      _ => 'autumn',
    };
  }

  /// Stored matches for [q] (best first) and which one is showing.
  ({List<BackgroundPhoto> photos, int index})? cachedFor(PhotoQuery q) {
    final raw = _prefs.getString('photos:${q.key}');
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final at = DateTime.parse(j['at'] as String);
      if (DateTime.now().difference(at) > keepFor) return null;
      final photos = [
        for (final p in (j['photos'] as List)) BackgroundPhoto.fromJson((p as Map).cast<String, dynamic>()),
      ];
      if (photos.isEmpty) return null;
      return (photos: photos, index: (j['i'] as int? ?? 0) % photos.length);
    } catch (_) {
      return null;
    }
  }

  Future<void> _store(PhotoQuery q, List<BackgroundPhoto> photos, int index, {DateTime? at}) =>
      _prefs.setString(
        'photos:${q.key}',
        jsonEncode({
          'at': (at ?? DateTime.now()).toIso8601String(),
          'i': index,
          'photos': [for (final p in photos) p.toJson()],
        }),
      );

  /// Pull to refresh: move on to the next matching photo for this place
  /// (the list itself is kept, so this costs no searches).
  Future<void> advance(Place place, Forecast f) async {
    final q = queryFor(place, f);
    final c = cachedFor(q);
    if (c == null) return;
    final raw = jsonDecode(_prefs.getString('photos:${q.key}')!) as Map<String, dynamic>;
    await _store(q, c.photos, (c.index + 1) % c.photos.length, at: DateTime.parse(raw['at'] as String));
  }

  /// Any photo previously shown for this place (used when we may not download).
  BackgroundPhoto? anyFor(Place p) {
    final raw = _prefs.getString('photoLast:${p.id}');
    if (raw == null) return null;
    try {
      return BackgroundPhoto.fromJson((jsonDecode(raw) as Map).cast<String, dynamic>());
    } catch (_) {
      return null;
    }
  }

  Future<bool> _mayDownload(DataLimit limit) async {
    if (limit == DataLimit.unlimited) return true;
    final c = await _connectivity.checkConnectivity();
    final onWifi = c.contains(ConnectivityResult.wifi) || c.contains(ConnectivityResult.ethernet);
    if (onWifi) return true;
    if (limit == DataLimit.wifiOnly) return false;
    final budgetKb = switch (limit) { DataLimit.mb1 => 1024, DataLimit.mb5 => 5120, _ => 10240 };
    final day = DateTime.now().toIso8601String().substring(0, 10);
    final used = _prefs.getString('photoBudgetDay') == day ? (_prefs.getInt('photoBudgetKb') ?? 0) : 0;
    if (used + approxPhotoKb > budgetKb) return false;
    await _prefs.setString('photoBudgetDay', day);
    await _prefs.setInt('photoBudgetKb', used + approxPhotoKb);
    return true;
  }

  Future<BackgroundPhoto?> photoFor(Place place, Forecast f, DataLimit limit) async {
    final q = queryFor(place, f);
    final hit = cachedFor(q);
    if (hit != null) {
      final photo = hit.photos[hit.index];
      // Showing a not-yet-downloaded photo counts against the data limit;
      // if we may not download, stay with the last one shown.
      if (hit.index > 0 && !await _mayDownload(limit)) return anyFor(place) ?? hit.photos.first;
      await _prefs.setString('photoLast:${place.id}', jsonEncode(photo.toJson()));
      return photo;
    }
    if (!await _mayDownload(limit)) return anyFor(place);
    final found = await _api.findAll(q);
    if (found.isEmpty) return anyFor(place);
    // Start at a different match each day so the first photo varies too.
    final day = DateTime.now();
    final int start = Object.hash(place.id, day.year, day.month, day.day).abs() % min<int>(3, found.length);
    await _store(q, found, start);
    await _prefs.setString('photoLast:${place.id}', jsonEncode(found[start].toJson()));
    return found[start];
  }
}
