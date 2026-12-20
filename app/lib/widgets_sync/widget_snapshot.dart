import '../core/units.dart';
import '../domain/condition.dart';
import '../domain/location.dart';
import '../domain/weather.dart';

/// Name of the PNG drawn for home-screen widgets (`res/drawable-nodpi/wi_<name>.png`).
String widgetIconName(IconKind k, bool isDay) {
  final base = switch (k) {
    IconKind.clear => 'clear',
    IconKind.mostlyClear => 'mostly_clear',
    IconKind.partlyCloudy => 'partly_cloudy',
    IconKind.cloudy => 'cloudy',
    IconKind.fog => 'fog',
    IconKind.drizzle => 'drizzle',
    IconKind.rain => 'rain',
    IconKind.heavyRain => 'heavy_rain',
    IconKind.showers => 'showers',
    IconKind.freezingRain => 'freezing_rain',
    IconKind.snow => 'snow',
    IconKind.heavySnow => 'heavy_snow',
    IconKind.sleet => 'sleet',
    IconKind.thunder => 'thunder',
    IconKind.hail => 'hail',
  };
  const dayNight = {IconKind.clear, IconKind.mostlyClear, IconKind.partlyCloudy, IconKind.showers};
  return dayNight.contains(k) ? '${base}_${isDay ? 'day' : 'night'}' : base;
}

/// Data shown by the Android widgets. The native side (Kotlin) builds the
/// same structure when it refreshes in the background.
Map<String, dynamic> buildWidgetSnapshot(Place place, Forecast f, Units u) {
  final now = f.localNow();
  final hours = f.upcomingHours(count: 6, now: now).skip(1).take(5);
  return {
    'name': place.name,
    'lat': place.latitude,
    'lon': place.longitude,
    'current': place.isCurrent,
    'isDay': f.current.isDay,
    'tz': f.timezoneAbbreviation,
    'offset': f.utcOffset.inSeconds,
    'updated': f.fetchedAt.millisecondsSinceEpoch,
    'temp': u.temp(f.current.temperature),
    'desc': f.current.condition.description(isDay: f.current.isDay),
    'icon': widgetIconName(f.current.condition.icon, f.current.isDay),
    'hi': u.temp(f.today.max),
    'lo': u.temp(f.today.min),
    'hours': [
      for (final h in hours)
        {'t': hourLabel(h.time), 'icon': widgetIconName(h.condition.icon, h.isDay), 'temp': u.temp(h.temperature)},
    ],
    'days': [
      for (final d in f.daily.take(5))
        {
          'd': weekdayShort(d.date),
          'icon': widgetIconName(d.condition.icon, true),
          'hi': u.temp(d.max),
          'lo': u.temp(d.min),
        },
    ],
  };
}
