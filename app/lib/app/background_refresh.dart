import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:http/http.dart' as http;
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';

import '../data/api/http_json.dart';
import '../data/api/observation_api.dart';
import '../data/api/open_meteo_api.dart';
import '../data/repositories/settings_repository.dart';
import '../data/repositories/weather_repository.dart';
import '../domain/location.dart';
import '../widgets_sync/home_widget_sync.dart';

/// Background refresh while the app is closed:
/// WorkManager on Android (hourly), BGAppRefresh on iOS (opportunistic, the
/// system decides when, at most about hourly). Each run downloads the
/// forecasts of all pages, so the app opens on fresh data, and updates the
/// home-screen widget data.
const String kBackgroundTaskId = 'pl.piekielko.pogoda.refresh';

bool get supportsBackgroundTasks => Platform.isAndroid || Platform.isIOS;

Future<void> registerBackgroundRefresh() async {
  if (!supportsBackgroundTasks) return;
  await Workmanager().initialize(backgroundDispatcher);
  await Workmanager().registerPeriodicTask(
    kBackgroundTaskId,
    kBackgroundTaskId,
    frequency: const Duration(hours: 1),
    // The extra random 0-59 min spreads the runs of different installs.
    initialDelay: Duration(hours: 1, seconds: math.Random().nextInt(3600)),
    constraints: Constraints(networkType: NetworkType.connected),
    existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
  );
}

/// Entry point of the background isolate.
@pragma('vm:entry-point')
void backgroundDispatcher() {
  Workmanager().executeTask((task, input) async {
    WidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
    final client = http.Client();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final json = JsonHttp(client);
      await refreshAll(
        prefs,
        WeatherRepository(OpenMeteoApi(json), prefs, ObservationApi(json)),
      );
      return true;
    } on Object {
      return false;
    } finally {
      client.close();
    }
  });
}

/// The pages of the main screen as stored: last known own location (when
/// "Bieżąca lokalizacja" is on), then the saved places.
List<Place> storedPages(SettingsRepository repo) {
  final settings = repo.load();
  final current = settings.useCurrentLocation ? repo.loadLastCurrentPlace() : null;
  return [?current, ...repo.loadPlaces()];
}

/// Downloads every page whose forecast is older than [WeatherRepository.maxAge]
/// and hands them to the widgets. Returns the places refreshed.
Future<List<Place>> refreshAll(SharedPreferences prefs, WeatherRepository weather) async {
  final repo = SettingsRepository(prefs);
  final pages = storedPages(repo);
  final done = <Place>[];
  for (final p in pages) {
    final cached = weather.cached(p);
    if (cached != null && weather.isFresh(cached)) continue;
    try {
      final f = await weather.fetch(p);
      done.add(p);
      try {
        await HomeWidgetSync().sync(p, f, repo.load(), firstId: pages.first.id);
      } catch (_) {
        // Widgets are best effort (none on iOS yet).
      }
    } catch (_) {
      // Offline or server trouble: keep the stored forecast, try the next.
    }
  }
  return done;
}

/// While the app is on screen: refreshes stale data every hour (at a random
/// offset within the hour) and when the app comes back to the foreground.
/// [onRefresh] does the work.
class ForegroundRefresher {
  ForegroundRefresher({required this.onRefresh, Duration period = const Duration(hours: 1), math.Random? random}) {
    final phase = Duration(seconds: (random ?? math.Random()).nextInt(period.inSeconds));
    _first = Timer(phase, () {
      _first = null;
      _run();
      _periodic = Timer.periodic(period, (_) => _run());
    });
    _lifecycle = AppLifecycleListener(onResume: _run);
  }

  final Future<void> Function() onRefresh;
  Timer? _first, _periodic;
  late final AppLifecycleListener _lifecycle;
  Future<void>? _running;

  void _run() => _running ??= onRefresh().whenComplete(() => _running = null);

  void dispose() {
    _first?.cancel();
    _periodic?.cancel();
    _lifecycle.dispose();
  }
}
