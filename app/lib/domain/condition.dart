import '../l10n/l10n.dart';

/// Icon families drawn by `WeatherIcon`. The same names are used for the
/// PNGs rendered for the Android home-screen widgets (`wi_<name>.png`).
enum IconKind {
  clear,
  mostlyClear,
  partlyCloudy,
  cloudy,
  fog,
  drizzle,
  rain,
  heavyRain,
  showers,
  freezingRain,
  snow,
  heavySnow,
  sleet,
  thunder,
  hail,
}

/// Broad weather class used to pick a fitting background photo.
enum PhotoMood { clear, cloudy, fog, rain, snow, storm }

/// A WMO weather interpretation code (as returned by Open-Meteo) plus
/// everything the UI needs to show it.
class Condition {
  const Condition(this.code);

  final int code;

  IconKind get icon => switch (code) {
        0 => IconKind.clear,
        1 => IconKind.mostlyClear,
        2 => IconKind.partlyCloudy,
        3 => IconKind.cloudy,
        45 || 48 => IconKind.fog,
        51 || 53 || 55 => IconKind.drizzle,
        56 || 57 || 66 || 67 => IconKind.freezingRain,
        61 || 63 => IconKind.rain,
        65 => IconKind.heavyRain,
        80 || 81 || 82 => IconKind.showers,
        71 || 73 || 77 => IconKind.snow,
        75 || 86 => IconKind.heavySnow,
        85 => IconKind.sleet,
        95 => IconKind.thunder,
        96 || 99 => IconKind.hail,
        _ => IconKind.cloudy,
      };

  PhotoMood get mood => switch (icon) {
        IconKind.clear || IconKind.mostlyClear => PhotoMood.clear,
        IconKind.partlyCloudy || IconKind.cloudy => PhotoMood.cloudy,
        IconKind.fog => PhotoMood.fog,
        IconKind.snow || IconKind.heavySnow || IconKind.sleet => PhotoMood.snow,
        IconKind.thunder || IconKind.hail => PhotoMood.storm,
        _ => PhotoMood.rain,
      };

  bool get isPrecipitation => code >= 51;

  /// Description in the current language, worded like the original app.
  String description({required bool isDay}) => switch (code) {
        0 => isDay ? l10n.condSunny : l10n.condClear,
        1 => isDay ? l10n.condMostlySunny : l10n.condMostlyClear,
        2 => l10n.condPartlyCloudy,
        3 => l10n.condCloudy,
        45 => l10n.condFog,
        48 => l10n.condRime,
        51 => l10n.condLightDrizzle,
        53 => l10n.condDrizzle,
        55 => l10n.condDenseDrizzle,
        56 || 57 => l10n.condFreezingDrizzle,
        61 => l10n.condLightRain,
        63 => l10n.condRain,
        65 => l10n.condHeavyRain,
        66 || 67 => l10n.condFreezingRain,
        71 => l10n.condLightSnow,
        73 => l10n.condSnow,
        75 => l10n.condHeavySnow,
        77 => l10n.condSnowGrains,
        80 => l10n.condLightShowers,
        81 => l10n.condShowers,
        82 => l10n.condViolentShowers,
        85 => l10n.condLightSnowShowers,
        86 => l10n.condSnowShowers,
        95 => l10n.condThunder,
        96 || 99 => l10n.condThunderHail,
        _ => l10n.condCloudy,
      };

  /// Shorter phrase used in the "Dziś w ciągu dnia" summary.
  String summaryPhrase({required bool isDay}) => switch (code) {
        0 => isDay ? l10n.sumSunny : l10n.condClear,
        1 => isDay ? l10n.sumMostlySunny : l10n.sumMostlyClear,
        2 => l10n.sumPartlyCloudy,
        3 => l10n.condCloudy,
        _ => description(isDay: isDay),
      };
}
