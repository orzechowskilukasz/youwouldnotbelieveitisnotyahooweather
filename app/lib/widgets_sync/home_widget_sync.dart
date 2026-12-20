import 'dart:convert';
import 'dart:io';

import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';
import 'package:path_provider/path_provider.dart';

import '../core/units.dart';
import '../domain/location.dart';
import '../domain/photo.dart';
import '../domain/settings.dart';
import '../domain/weather.dart';
import '../l10n/l10n.dart';
import '../presentation/providers/providers.dart';
import 'widget_snapshot.dart';

/// Pushes every page's weather (and photo) to the Android home-screen
/// widgets; each widget shows the place picked in its settings, or the
/// first page. The native `WeatherWidgetWorker` keeps them fresh when the
/// app is closed.
///
/// Keys in the "HomeWidgetPreferences" file (all strings):
///   w_unit ("c"/"f"), w_first (id of the first page),
///   `w_snap_<placeId>` (JSON with lat/lon), `w_bg_<placeId>` (file path),
///   `w_credit_<placeId>` ("© autor: X, źródło: flickr" in the app's language),
///   `wc_<widgetId>` (the widget's settings, written natively).
class HomeWidgetSync {
  static const providers = ['WeatherWidgetSmall', 'WeatherWidget4x1', 'WeatherWidget4x2', 'WeatherWidgetClock'];
  static const _pkg = 'pl.piekielko.pogoda.widget';
  static const _legacy = ['w_lat', 'w_lon', 'w_snapshot', 'w_bg', 'w_credit'];

  Future<void> maybeSync(Ref ref, Place place, Forecast f) async {
    try {
      final pages = ref.read(pagesProvider);
      await sync(place, f, ref.read(settingsProvider), firstId: pages.isEmpty ? place.id : pages.first.id);
    } catch (_) {
      // Widgets are best effort (and absent in tests).
    }
  }

  Future<void> maybeSyncPhoto(Ref ref, Place place, BackgroundPhoto? photo) async {
    try {
      if (photo == null) return;
      await syncPhoto(place, photo);
    } catch (_) {}
  }

  Future<void> sync(Place place, Forecast f, AppSettings settings, {String? firstId}) async {
    if (!Platform.isAndroid) return;
    final units = Units(settings.unit);
    await HomeWidget.saveWidgetData<String>('w_unit', settings.unit == TempUnit.fahrenheit ? 'f' : 'c');
    if (firstId != null) await HomeWidget.saveWidgetData<String>('w_first', firstId);
    await HomeWidget.saveWidgetData<String>('w_snap_${place.id}', jsonEncode(buildWidgetSnapshot(place, f, units)));
    for (final k in _legacy) {
      await HomeWidget.saveWidgetData<String>(k, null);
    }
    await _update();
  }

  /// Copies the (already cached) background photo to a stable file and
  /// hands its path to the widgets.
  Future<void> syncPhoto(Place place, BackgroundPhoto photo) async {
    if (!Platform.isAndroid) return;
    final src = await DefaultCacheManager().getSingleFile(photo.url);
    final dir = await getApplicationSupportDirectory();
    final safe = place.id.replaceAll(RegExp(r'[^A-Za-z0-9_.-]'), '_');
    final dst = File('${dir.path}/widget_bg_$safe.jpg');
    await src.copy(dst.path);
    await HomeWidget.saveWidgetData<String>('w_bg_${place.id}', dst.path);
    await HomeWidget.saveWidgetData<String>('w_credit_${place.id}', '${l10n.photoCredit(photo.author)}${photo.source}');
    await HomeWidget.saveWidgetData<String>('w_bg_ver', DateTime.now().millisecondsSinceEpoch.toString());
    await _update();
  }

  Future<void> _update() async {
    for (final p in providers) {
      await HomeWidget.updateWidget(qualifiedAndroidName: '$_pkg.$p');
    }
  }
}
