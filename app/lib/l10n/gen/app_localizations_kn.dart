// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get widgetSettings => 'ವಿಜೆಟ್ ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get currentLocation => 'ಪ್ರಸ್ತುತ ಸ್ಥಳ';

  @override
  String get addCity => 'ನಗರ ಸೇರಿಸಿ';

  @override
  String get editLocations => 'ಸ್ಥಳಗಳನ್ನು ಎಡಿಟ್ ಮಾಡಿ';

  @override
  String get myLocations => 'ನನ್ನ ಸ್ಥಳಗಳು';

  @override
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get noLocations => 'ಯಾವುದೇ ಸ್ಥಳಗಳನ್ನು ಆಯ್ಕೆ ಮಾಡಿಲ್ಲ';

  @override
  String get on => 'ಆನ್‌ ಮಾಡಿ';

  @override
  String get off => 'ಆಫ್‌ ಮಾಡಿ';

  @override
  String deleteLocation(Object name) {
    return 'ಅಳಿಸಿ: $name';
  }

  @override
  String get searchHint => 'ನಗರ ಅಥವಾ ಪಿನ್‌ ಕೋಡ್‌ ನಮೂದಿಸಿ';

  @override
  String get noConnection => 'ಸಂಪರ್ಕವಿಲ್ಲ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get done => 'ಮಾಡಿದೆ';

  @override
  String get retry => 'ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get menu => 'ಮೆನು';

  @override
  String get tools => 'ಪರಿಕರಗಳು';

  @override
  String get lowAccuracy => 'ಕಡಿಮೆ ಸ್ಥಳ ನಿಖರತೆ';

  @override
  String get locationServicesOff => 'ಸ್ಥಳ ಸೇವೆಗಳನ್ನು ನಿಷ್ಕ್ರಿಯಗೊಳಿಸಲಾಗಿದೆ';

  @override
  String get locationRationale =>
      'ನಿಮ್ಮ ಸ್ಥಳೀಯ ಹವಾಮಾನ ಮುನ್ಸೂಚನೆ ನೀಡಲು ನಿಮ್ಮ ಸಾಧನದ ಸ್ಥಳಕ್ಕೆ ಹವಾಮಾನಕ್ಕೆ ಪ್ರವೇಶ ಅವಕಾಶ ಅಗತ್ಯವಿದೆ';

  @override
  String get enableLocation => 'ಸ್ಥಳ ಆನ್ ಮಾಡಿ';

  @override
  String get allow => 'ಪ್ರವೇಶ ಅನುಮತಿಸಿ';

  @override
  String get removeCurrentLocation => 'ಪ್ರಸ್ತುತ ಸ್ಥಳ ತೆಗೆದುಹಾಕಿ';

  @override
  String temperatureLabel(Object temp) {
    return 'ಪ್ರಸ್ತುತ ತಾಪಮಾನ: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'ಇಂದಿನ ಗರಿಷ್ಠ: $high, ಇಂದಿನ ಕನಿಷ್ಠ: $low';
  }

  @override
  String windChill(Object temp) {
    return 'ಶೀತಗಾಳಿ $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, ಮೂಲ: ';
  }

  @override
  String get poweredByOpenMeteo => 'ಹವಾಮಾನ ಡೇಟಾ: Open-Meteo';

  @override
  String get forecast => 'ಮುನ್ಸೂಚನೆ';

  @override
  String get forecastHeading => 'ಮುನ್ಸೂಚನೆ ಶೀರ್ಷಿಕೆ';

  @override
  String get fiveDays => '5ದಿ';

  @override
  String get tenDays => '10ದಿ';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. ಗರಿಷ್ಠ: $high. ಕನಿಷ್ಠ: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. ಗರಿಷ್ಠ: $high. ಕನಿಷ್ಠ: $low. ಆವಿಯ ಸಾಂದ್ರತೆ ಸಾಧ್ಯತೆ: $pop ಶೇಕಡಾವಾರು';
  }

  @override
  String get details => 'ವಿವರಗಳು';

  @override
  String get feelsLike => 'ಹೀಗೆ ಭಾವಿಸುತ್ತೇನೆ';

  @override
  String get humidity => 'ಆರ್ದ್ರತೆ';

  @override
  String get visibility => 'ಗೋಚರತೆ';

  @override
  String get uvIndex => 'UV ಇಂಡೆಕ್ಸ್';

  @override
  String get airQuality => 'ವಾಯು ಗುಣಮಟ್ಟ';

  @override
  String get uvLow => 'ಕಡಿಮೆ';

  @override
  String get uvModerate => 'ಮಧ್ಯಮ';

  @override
  String get uvHigh => 'ಅಧಿಕ';

  @override
  String get uvVeryHigh => 'ಅತ್ಯಂತ ಅಧಿಕ';

  @override
  String get uvExtreme => 'ವಿಪರೀತ';

  @override
  String get aqiGood => 'ಉತ್ತಮ';

  @override
  String get aqiFair => 'ಸಾಧಾರಣ';

  @override
  String get aqiModerate => 'ಮಧ್ಯಮ';

  @override
  String get aqiPoor => 'ಕಳಪೆ';

  @override
  String get aqiVeryPoor => 'ತುಂಬಾ ಕಳಪೆ';

  @override
  String get aqiExtremelyPoor => 'ಅತ್ಯಂತ ಕಳಪೆ';

  @override
  String todayForecast(Object text) {
    return 'ಇಂದು - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'ಇಂದು ರಾತ್ರಿ - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'ಗರಿಷ್ಠ $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'ಕನಿಷ್ಠ $temp';
  }

  @override
  String get summaryWindLight => 'ಲಘು, ಬದಲಾಗುವ ಗಾಳಿ.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir ದಿಕ್ಕಿನಿಂದ ಗಾಳಿ, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'ಗಾಳಿ $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'ಮಳೆಯ ಸಾಧ್ಯತೆ $pop%.';
  }

  @override
  String get precipitation => 'ಆವಿಯ ಸಾಂದ್ರತೆ';

  @override
  String get morning => 'ಬೆಳಿಗ್ಗೆ';

  @override
  String get afternoon => 'ಮಧ್ಯಾಹ್ನ';

  @override
  String get evening => 'ಸಂಜೆ';

  @override
  String get night => 'ರಾತ್ರಿ';

  @override
  String get precipNext2h => 'ಮುಂದಿನ 2 ಗಂಟೆಗಳಲ್ಲಿ ಮಳೆ:';

  @override
  String get windPressure => 'ಗಾಳಿ & ಒತ್ತಡ';

  @override
  String get wind => 'ಗಾಳಿ';

  @override
  String get pressure => 'ವಾಯುಭಾರಮಾಪಕ';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'ಗಾಳಿ: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'ವಾಯುಭಾರಮಾಪಕ: $value $unit.';
  }

  @override
  String get sunMoon => 'ಸೂರ್ಯ & ಚಂದ್ರ';

  @override
  String sunLabel(Object rise, Object set) {
    return 'ಸೂರ್ಯೋದಯ: $rise. ಸೂರ್ಯಾಸ್ತ: $set';
  }

  @override
  String get moonPhase0 => 'ಅಮಾವಾಸ್ಯೆ';

  @override
  String get moonPhase1 => 'ವೃದ್ಧಿಸುತ್ತಿರುವ ಅರ್ಧಚಂದ್ರ';

  @override
  String get moonPhase2 => 'ಮೊದಲ ಚತುರ್ಥಾಂಶ';

  @override
  String get moonPhase3 => 'ವೃದ್ಧಿಸುತ್ತಿರುವ ಚಂದ್ರ';

  @override
  String get moonPhase4 => 'ಹುಣ್ಣಿಮೆ';

  @override
  String get moonPhase5 => 'ಕ್ಷೀಣಿಸುತ್ತಿರುವ ಚಂದ್ರ';

  @override
  String get moonPhase6 => 'ಕೊನೆಯ ಚತುರ್ಥಾಂಶ';

  @override
  String get moonPhase7 => 'ಕ್ಷೀಣಿಸುತ್ತಿರುವ ಅರ್ಧಚಂದ್ರ';

  @override
  String get map => 'ನಕಾಶೆ';

  @override
  String get mapHeading => 'ನಕ್ಷೆ ಶೀರ್ಷಿಕೆ';

  @override
  String get radar => 'ರಾಡಾರ್';

  @override
  String get satellite => 'ಸ್ಯಾಟಲೈಟ್';

  @override
  String get openFullMap => 'ನಕ್ಷೆಯನ್ನು ಪೂರ್ಣ ಪರದೆಯಲ್ಲಿ ತೆರೆಯಿರಿ';

  @override
  String get radarScale => 'ಗಂಟೆಗೆ 1 ರಿಂದ 12 ಮಿಲಿಮೀಟರ್ ಮಳೆಯ ಪ್ರಮಾಣ';

  @override
  String alertsTitle(Object place) {
    return 'ಎಚ್ಚರಿಕೆಗಳು – $place';
  }

  @override
  String alertSource(Object source) {
    return 'ಮೂಲ: $source';
  }

  @override
  String get loadError =>
      'ಹವಾಮಾನವನ್ನು ಪಡೆಯಲು ಸಾಧ್ಯವಾಗುತ್ತಿಲ್ಲ.\nನಿಮ್ಮ ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕವನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String get openPhotoPage => 'ಫೋಟೋ ಪುಟವನ್ನು ತೆರೆಯಿರಿ';

  @override
  String get openOpenMeteo => 'Open-Meteo ವೆಬ್‌ಸೈಟ್ ತೆರೆಯಿರಿ';

  @override
  String get tempUnit => 'ಯೂನಿಟ್‌ಗಳು';

  @override
  String get cellularLimits => 'ಸೆಲ್ಯುಲರ್ ಡೇಟಾ ಮಿತಿಗಳು';

  @override
  String get version => 'ಆವೃತ್ತಿ';

  @override
  String get dataWifiOnly => 'Wi-Fi ಮಾತ್ರ - ಸೆಲ್ಯುಲರ್ ಡೇಟಾ ಇಲ್ಲ';

  @override
  String dataPerDay(Object mb) {
    return '$mbಎಂಬಿ ಪ್ರತಿ ದಿನ';
  }

  @override
  String get dataUnlimited => 'ಅನಿಯಮಿತ ಸೆಲ್ಯುಲರ್ ಡೇಟಾ';

  @override
  String get cellularLimitsInfo =>
      'ಮೊಬೈಲ್ ಡೇಟಾದಲ್ಲಿ ಹಿನ್ನೆಲೆ ಫೋಟೋ ಡೌನ್‌ಲೋಡ್‌ಗಳನ್ನು ಮಿತಿಗೊಳಿಸುತ್ತದೆ.';

  @override
  String get credits =>
      'ಹವಾಮಾನ ಡೇಟಾ: Open-Meteo.com (CC BY 4.0). ಎಚ್ಚರಿಕೆಗಳು: MeteoAlarm / NWS. ನಕ್ಷೆಗಳು: © OpenStreetMap, ರಾಡಾರ್: RainViewer, ಮೋಡಗಳು: EUMETSAT. ಫೋಟೋಗಳು: Flickr, Openverse, Wikimedia Commons — ಹಕ್ಕುಗಳು ಲೇಖಕರಿಗೆ ಸೇರಿವೆ.';

  @override
  String get showPhoto => 'ಫೋಟೋ ತೋರಿಸಿ';

  @override
  String get showBackground => 'ಹಿನ್ನೆಲೆ ತೋರಿಸಿ';

  @override
  String get showHighLow => 'ಗರಿಷ್ಠ/ಕನಿಷ್ಠ ತಾಪಮಾನ ತೋರಿಸಿ';

  @override
  String get location => 'ಸ್ಥಳ';

  @override
  String get openAppAddPlace => 'ಆ್ಯಪ್ ತೆರೆದು ಸ್ಥಳವನ್ನು ಸೇರಿಸಿ.';

  @override
  String get createWidget => 'ವಿಜೆಟ್‌ ರಚಿಸಿ';

  @override
  String get noWidgets => 'ನಿಮ್ಮ ಹೋಮ್‌ ಸ್ಕ್ರೀನ್‌ಗೆ ಹವಾಮಾನ ವಿಜೆಟ್‌ ಸೇರಿಸಿ';

  @override
  String get widgetClock => 'ಗಡಿಯಾರದೊಂದಿಗೆ Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ಆ್ಯಪ್ ತೆರೆಯಿರಿ';

  @override
  String get condSunny => 'ಬಿಸಿಲು';

  @override
  String get condClear => 'ಸ್ಪಷ್ಟ';

  @override
  String get condMostlySunny => 'ಬಹುಪಾಲು ಬಿಸಿಲು';

  @override
  String get condMostlyClear => 'ಬಹುಪಾಲು ಸ್ಪಷ್ಟ';

  @override
  String get condPartlyCloudy => 'ಭಾಗಶಃ ಮೋಡ ಕವಿದ';

  @override
  String get condCloudy => 'ಮೋಡತುಂಬಿದ';

  @override
  String get condFog => 'ಮಂಜು';

  @override
  String get condRime => 'ಹೆಪ್ಪುಗಟ್ಟುವ ಮಂಜು';

  @override
  String get condLightDrizzle => 'ಲಘು ತುಂತುರು';

  @override
  String get condDrizzle => 'ತುಂತುರು ಮಳೆ';

  @override
  String get condDenseDrizzle => 'ದಟ್ಟ ತುಂತುರು';

  @override
  String get condFreezingDrizzle => 'ಮರಗಟ್ಟಿಸುವ ತುಂತುರು ಮಳೆ';

  @override
  String get condLightRain => 'ಲಘು ಮಳೆ';

  @override
  String get condRain => 'ಮಳೆ';

  @override
  String get condHeavyRain => 'ಭಾರಿ ಮಳೆ';

  @override
  String get condFreezingRain => 'ಮರಗಟ್ಟಿಸುವ ಮಳೆ';

  @override
  String get condLightSnow => 'ಲಘು ಹಿಮ';

  @override
  String get condSnow => 'ಹಿಮ';

  @override
  String get condHeavySnow => 'ಭಾರೀ ಹಿಮ';

  @override
  String get condSnowGrains => 'ಹಿಮ ಕಣಗಳು';

  @override
  String get condLightShowers => 'ಅಲ್ಲಲ್ಲಿ ಮಳೆ';

  @override
  String get condShowers => 'ಸುರಿಮಳೆ';

  @override
  String get condViolentShowers => 'ಭಾರಿ ಮಳೆ';

  @override
  String get condLightSnowShowers => 'ಅಲ್ಲಲ್ಲಿ ಹಿಮಪಾತ';

  @override
  String get condSnowShowers => 'ತುಂತುರು ಹಿಮ ಮಳೆ';

  @override
  String get condThunder => 'ಗುಡುಗು ಸಿಡಿಲುಗಳು';

  @override
  String get condThunderHail => 'ಆಲಿಕಲ್ಲು ಸಹಿತ ಗುಡುಗು ಸಹಿತ ಮಳೆ';

  @override
  String get sumSunny => 'ಬಿಸಿಲು';

  @override
  String get sumMostlySunny => 'ಬಹುಪಾಲು ಬಿಸಿಲು';

  @override
  String get sumMostlyClear => 'ಬಹುಪಾಲು ಸ್ಪಷ್ಟ';

  @override
  String get sumPartlyCloudy => 'ಭಾಗಶಃ ಮೋಡ ಕವಿದ';
}
