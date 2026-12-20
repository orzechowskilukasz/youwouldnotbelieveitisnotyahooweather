export '../../data/repositories/location_service.dart' show LocationStatus;

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/units.dart';
import '../../data/api/alerts_api.dart';
import '../../data/api/geocoding_api.dart';
import '../../data/api/http_json.dart';
import '../../data/api/observation_api.dart';
import '../../data/api/open_meteo_api.dart';
import '../../data/api/photo_api.dart';
import '../../data/repositories/location_service.dart';
import '../../data/repositories/photo_repository.dart';
import '../../data/repositories/settings_repository.dart';
import '../../data/repositories/weather_repository.dart';
import '../../domain/alert.dart';
import '../../domain/location.dart';
import '../../domain/photo.dart';
import '../../domain/settings.dart';
import '../../domain/weather.dart';
import '../../l10n/l10n.dart';
import '../../widgets_sync/home_widget_sync.dart';

// ---- Infrastructure (dependency injection) ---------------------------------

/// Overridden in `main()` with the loaded instance.
final sharedPrefsProvider = Provider<SharedPreferences>((ref) => throw UnimplementedError());

final httpClientProvider = Provider<http.Client>((ref) {
  final c = http.Client();
  ref.onDispose(c.close);
  return c;
});

final jsonHttpProvider = Provider((ref) => JsonHttp(ref.watch(httpClientProvider)));
final openMeteoApiProvider = Provider((ref) => OpenMeteoApi(ref.watch(jsonHttpProvider)));
final geocodingApiProvider = Provider((ref) => GeocodingApi(ref.watch(jsonHttpProvider)));
final alertsApiProvider = Provider((ref) => AlertsApi(ref.watch(jsonHttpProvider)));
final photoApiProvider = Provider((ref) => PhotoApi(ref.watch(jsonHttpProvider)));

final settingsRepositoryProvider = Provider((ref) => SettingsRepository(ref.watch(sharedPrefsProvider)));
final observationApiProvider = Provider((ref) => ObservationApi(ref.watch(jsonHttpProvider)));
final weatherRepositoryProvider = Provider((ref) => WeatherRepository(
      ref.watch(openMeteoApiProvider),
      ref.watch(sharedPrefsProvider),
      ref.watch(observationApiProvider),
    ));
final photoRepositoryProvider = Provider(
  (ref) => PhotoRepository(ref.watch(photoApiProvider), ref.watch(sharedPrefsProvider), Connectivity()),
);
final locationServiceProvider = Provider((ref) => LocationService(ref.watch(geocodingApiProvider)));
final homeWidgetSyncProvider = Provider((ref) => HomeWidgetSync());

// ---- Settings ---------------------------------------------------------------

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> update(AppSettings Function(AppSettings) change) async {
    state = change(state);
    await ref.read(settingsRepositoryProvider).save(state);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

final unitsProvider = Provider((ref) => Units(ref.watch(settingsProvider.select((s) => s.unit))));

// ---- Places -----------------------------------------------------------------

/// Places added by the user ("Moje lokalizacje"), in display order.
class SavedPlacesNotifier extends Notifier<List<Place>> {
  @override
  List<Place> build() => ref.watch(settingsRepositoryProvider).loadPlaces();

  Future<void> _set(List<Place> v) async {
    state = v;
    await ref.read(settingsRepositoryProvider).savePlaces(v);
  }

  /// Returns false when the place is already on the list.
  Future<bool> add(Place p) async {
    if (state.any((e) => e.id == p.id)) return false;
    await _set([...state, p]);
    return true;
  }

  Future<void> remove(Place p) => _set(state.where((e) => e.id != p.id).toList());

  /// [newIndex] is the final position (already adjusted for the removal).
  Future<void> reorder(int oldIndex, int newIndex) {
    final l = [...state];
    l.insert(newIndex, l.removeAt(oldIndex));
    return _set(l);
  }
}

final savedPlacesProvider = NotifierProvider<SavedPlacesNotifier, List<Place>>(SavedPlacesNotifier.new);

/// The device location, when "Bieżąca lokalizacja" is on. Starts with the
/// last known place so the first page appears without waiting for GPS.
class CurrentPlaceNotifier extends AsyncNotifier<Place?> {
  @override
  Future<Place?> build() async {
    final on = ref.watch(settingsProvider.select((s) => s.useCurrentLocation));
    if (!on) return null;
    final repo = ref.read(settingsRepositoryProvider);
    final last = repo.loadLastCurrentPlace();
    if (last != null) {
      state = AsyncData(last);
      _locate(); // refresh in the background
      return last;
    }
    return _locate();
  }

  Future<Place?> _locate({bool ask = true}) async {
    final repo = ref.read(settingsRepositoryProvider);
    void report(LocationStatus s) {
      if (ref.mounted) ref.read(locationStatusProvider.notifier).set(s);
    }

    final (p, status) = await ref.read(locationServiceProvider).locate(ask: ask, onStatus: report);
    report(status);
    if (p == null) return repo.loadLastCurrentPlace();
    final last = repo.loadLastCurrentPlace();
    await repo.saveLastCurrentPlace(p);
    // Only update when moved noticeably (≈2 km) to avoid needless reloads.
    if (last == null || (last.latitude - p.latitude).abs() > 0.02 || (last.longitude - p.longitude).abs() > 0.02 || last.name != p.name) {
      if (ref.mounted) state = AsyncData(p);
    }
    return p;
  }

  /// Looks again without asking for permission (that's "Zezwól").
  Future<void> relocate() async {
    await _locate(ask: false);
  }
}

final currentPlaceProvider = AsyncNotifierProvider<CurrentPlaceNotifier, Place?>(CurrentPlaceNotifier.new);

/// State of location access, set on every attempt to locate the device.
class LocationStatusNotifier extends Notifier<LocationStatus> {
  @override
  LocationStatus build() => LocationStatus.ok;
  void set(LocationStatus s) => state = s;
}

final locationStatusProvider = NotifierProvider<LocationStatusNotifier, LocationStatus>(LocationStatusNotifier.new);

/// Location access is blocked (off or not allowed): the current-location
/// page shows a location banner instead of the weather.
bool locationBlocked(LocationStatus s) => s == LocationStatus.serviceOff || s == LocationStatus.denied;

/// Stand-in page for "Bieżąca lokalizacja" while the location is unknown
/// and blocked, so the banner explaining why has somewhere to appear.
Place get blockedCurrentPlace => Place(
  id: Place.currentId,
  name: l10n.currentLocation,
  latitude: 0,
  longitude: 0,
  isCurrent: true,
);

/// Pages of the main screen: current location first, then saved places.
final pagesProvider = Provider<List<Place>>((ref) {
  var current = ref.watch(currentPlaceProvider).value;
  if (current == null &&
      ref.watch(settingsProvider.select((s) => s.useCurrentLocation)) &&
      locationBlocked(ref.watch(locationStatusProvider))) {
    current = blockedCurrentPlace;
  }
  final saved = ref.watch(savedPlacesProvider);
  return [?current, ...saved];
});

/// Index of the page shown on the main screen.
class PageIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;
  void set(int i) => state = i;
}

final pageIndexProvider = NotifierProvider<PageIndexNotifier, int>(PageIndexNotifier.new);

// ---- Weather ----------------------------------------------------------------

/// Emits the stored forecast at once (if any), then the fresh one.
final forecastProvider = StreamProvider.family<Forecast, Place>((ref, place) async* {
  final repo = ref.read(weatherRepositoryProvider);
  final cached = repo.cached(place);
  if (cached != null) yield cached;
  if (cached == null || !repo.isFresh(cached)) {
    try {
      final fresh = await repo.fetch(place);
      ref.read(homeWidgetSyncProvider).maybeSync(ref, place, fresh);
      yield fresh;
    } catch (e) {
      if (cached == null) rethrow;
    }
  } else {
    ref.read(homeWidgetSyncProvider).maybeSync(ref, place, cached);
  }
});

final alertsProvider = FutureProvider.family<List<WeatherAlert>, Place>((ref, place) async {
  final all = await ref.read(alertsApiProvider).forPlace(place);
  final now = DateTime.now().toUtc();
  return all.where((a) => a.isActive(now)).toList();
});

final photoProvider = FutureProvider.family<BackgroundPhoto?, Place>((ref, place) async {
  final f = await ref.watch(forecastProvider(place).future);
  final limit = ref.read(settingsProvider).dataLimit;
  final photo = await ref.read(photoRepositoryProvider).photoFor(place, f, limit);
  ref.read(homeWidgetSyncProvider).maybeSyncPhoto(ref, place, photo);
  return photo;
});

/// Downloads fresh data for a place (pull to refresh); keeps the old data on failure.
/// Like the classic app, a refresh also brings a different background photo.
Future<void> refreshPlace(WidgetRef ref, Place place) async {
  try {
    await ref.read(weatherRepositoryProvider).fetch(place);
  } catch (_) {}
  final f = ref.read(weatherRepositoryProvider).cached(place);
  if (f != null) await ref.read(photoRepositoryProvider).advance(place, f);
  ref.invalidate(forecastProvider(place));
  ref.invalidate(alertsProvider(place));
}
