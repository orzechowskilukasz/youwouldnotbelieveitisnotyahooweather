// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get widgetSettings => 'વિજેટ સેટિંગ્સ';

  @override
  String get currentLocation => 'વર્તમાન સ્થાન';

  @override
  String get addCity => 'શહેર ઉમેરો';

  @override
  String get editLocations => 'સ્થાનો સંપાદિત કરો';

  @override
  String get myLocations => 'મારા સ્થાનો';

  @override
  String get settings => 'સેટિંગ્સ';

  @override
  String get noLocations => 'કોઈ સ્થાનો પસંદ કરેલા નથી';

  @override
  String get on => 'ચાલુ કરો';

  @override
  String get off => 'બંધ કરો';

  @override
  String deleteLocation(Object name) {
    return 'કાઢી નાખો: $name';
  }

  @override
  String get searchHint => 'શહેર અથવા ઝિપ કોડ દાખલ કરો';

  @override
  String get noConnection => 'જોડાણ નથી';

  @override
  String get close => 'બંધ કરો';

  @override
  String get done => 'થઈ ગયું';

  @override
  String get retry => 'ફરી પ્રયાસ કરો';

  @override
  String get menu => 'મેનૂ';

  @override
  String get tools => 'સાધનો';

  @override
  String get lowAccuracy => 'ઓછા સ્થાનની ચોકસાઈ';

  @override
  String get locationServicesOff => 'સ્થાન સેવા અક્ષમ કરેલ છે';

  @override
  String get locationRationale =>
      'વેધરને તમારાં ઉપકરણના સ્થાનની પહોંચ મેળવવી જરૂરી છે જેથી તમને સ્થાનિક આગાહી આપી શકાય';

  @override
  String get enableLocation => 'સ્થાન સેવા શરૂ કરો';

  @override
  String get allow => 'પ્રવેશની પરવાનગી આપો';

  @override
  String get removeCurrentLocation => 'વર્તમાન સ્થાન દૂર કરો';

  @override
  String temperatureLabel(Object temp) {
    return 'વર્તમાન તાપમાન: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'આજે મહત્તમ: $high, આજે લઘુતમ: $low';
  }

  @override
  String windChill(Object temp) {
    return 'ઠંડોપવન $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, સ્રોત: ';
  }

  @override
  String get poweredByOpenMeteo => 'હવામાન ડેટા: Open-Meteo';

  @override
  String get forecast => 'આગાહી';

  @override
  String get forecastHeading => 'આગાહીની શીર્ષક';

  @override
  String get fiveDays => '5 દિવસ';

  @override
  String get tenDays => '10 દિવસ';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. વધુ: $high. ઓછુ: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. વધુ: $high. ઓછુ: $low. છાંટા પડવાની સંભાવના: $pop ટકા';
  }

  @override
  String get details => 'વિગતો';

  @override
  String get feelsLike => 'આવો અનુભવ થાય છે';

  @override
  String get humidity => 'ભેજનું પ્રમાણ';

  @override
  String get visibility => 'દૃશ્યતા';

  @override
  String get uvIndex => 'યુવી સૂચકાંક';

  @override
  String get airQuality => 'હવાની ગુણવત્તા';

  @override
  String get uvLow => 'ઓછુ';

  @override
  String get uvModerate => 'મધ્યમ';

  @override
  String get uvHigh => 'વધુ';

  @override
  String get uvVeryHigh => 'અતિ વધુ';

  @override
  String get uvExtreme => 'અત્યંત';

  @override
  String get aqiGood => 'સારી';

  @override
  String get aqiFair => 'ઠીક';

  @override
  String get aqiModerate => 'મધ્યમ';

  @override
  String get aqiPoor => 'ખરાબ';

  @override
  String get aqiVeryPoor => 'ખૂબ ખરાબ';

  @override
  String get aqiExtremelyPoor => 'અત્યંત ખરાબ';

  @override
  String todayForecast(Object text) {
    return 'આજનો દિવસ - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'આજની રાત્રિ - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'મહત્તમ $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'લઘુત્તમ $temp';
  }

  @override
  String get summaryWindLight => 'હળવો, બદલાતો પવન.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir દિશામાંથી પવન, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'પવન $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'વરસાદની સંભાવના $pop%.';
  }

  @override
  String get precipitation => 'હળવા છાંટાનો વરસાદ';

  @override
  String get morning => 'સવાર';

  @override
  String get afternoon => 'બપોરપછી';

  @override
  String get evening => 'સાંજ';

  @override
  String get night => 'રાત';

  @override
  String get precipNext2h => 'આગામી 2 કલાકમાં વરસાદ:';

  @override
  String get windPressure => 'પવન અને દબાણ';

  @override
  String get wind => 'પવન';

  @override
  String get pressure => 'બોરોમીટર';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'પવન: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'બોરોમીટર: $value $unit.';
  }

  @override
  String get sunMoon => 'સૂર્ય અને ચંદ્ર';

  @override
  String sunLabel(Object rise, Object set) {
    return 'સૂર્યોદય: $rise. સૂર્યાસ્ત: $set';
  }

  @override
  String get moonPhase0 => 'અમાસ';

  @override
  String get moonPhase1 => 'વધતી બીજ';

  @override
  String get moonPhase2 => 'પ્રથમ ચતુર્થાંશ';

  @override
  String get moonPhase3 => 'વધતો ચંદ્ર';

  @override
  String get moonPhase4 => 'પૂનમ';

  @override
  String get moonPhase5 => 'ઘટતો ચંદ્ર';

  @override
  String get moonPhase6 => 'અંતિમ ચતુર્થાંશ';

  @override
  String get moonPhase7 => 'ઘટતી બીજ';

  @override
  String get map => 'નકશો';

  @override
  String get mapHeading => 'નકશાનું શીર્ષક';

  @override
  String get radar => 'રડાર';

  @override
  String get satellite => 'ઉપગ્રહ';

  @override
  String get openFullMap => 'નકશો પૂર્ણ સ્ક્રીનમાં ખોલો';

  @override
  String get radarScale => 'કલાકદીઠ 1 થી 12 મિલીમીટર વરસાદનો સ્કેલ';

  @override
  String alertsTitle(Object place) {
    return 'ચેતવણીઓ – $place';
  }

  @override
  String alertSource(Object source) {
    return 'સ્રોત: $source';
  }

  @override
  String get loadError =>
      'હવામાન મેળવી શકાતું નથી.\nતમારું ઇન્ટરનેટ કનેક્શન તપાસો.';

  @override
  String get openPhotoPage => 'ફોટોનું પેજ ખોલો';

  @override
  String get openOpenMeteo => 'Open-Meteo વેબસાઇટ ખોલો';

  @override
  String get tempUnit => 'એકમો';

  @override
  String get cellularLimits => 'સેલ્યુલર ડેટા મર્યાદા';

  @override
  String get version => 'સંસ્કરણ';

  @override
  String get dataWifiOnly => 'માત્ર વાઈ-ફાઈ- સેલ્યુલર ડેટા નહીં';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB દરરોજ';
  }

  @override
  String get dataUnlimited => 'અમર્યાદિત સેલ્યુલર ડેટા';

  @override
  String get cellularLimitsInfo =>
      'મોબાઇલ ડેટા પર બેકગ્રાઉન્ડ ફોટાના ડાઉનલોડને મર્યાદિત કરે છે.';

  @override
  String get credits =>
      'હવામાન ડેટા: Open-Meteo.com (CC BY 4.0). ચેતવણીઓ: MeteoAlarm / NWS. નકશા: © OpenStreetMap, રડાર: RainViewer, વાદળો: EUMETSAT. ફોટા: Flickr, Openverse, Wikimedia Commons — અધિકારો તેમના લેખકોના છે.';

  @override
  String get showPhoto => 'ફોટો બતાવો';

  @override
  String get showBackground => 'બેકગ્રાઉન્ડ બતાવો';

  @override
  String get showHighLow => 'મહત્તમ/લઘુતમ તાપમાન બતાવો';

  @override
  String get location => 'સ્થાન';

  @override
  String get openAppAddPlace => 'ઍપ ખોલો અને સ્થળ ઉમેરો.';

  @override
  String get createWidget => 'વિજેટ બનાવો';

  @override
  String get noWidgets => 'તમારી હોમ સ્ક્રીન પર વેધર વિજેટ ઉમેરો';

  @override
  String get widgetClock => 'ઘડિયાળ સાથે Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ઍપ ખોલો';

  @override
  String get condSunny => 'તાપ';

  @override
  String get condClear => 'ચોખ્ખું';

  @override
  String get condMostlySunny => 'મોટાભાગે તાપ';

  @override
  String get condMostlyClear => 'મોટાભાગે ચોખ્ખું';

  @override
  String get condPartlyCloudy => 'અંશતઃ વાદળછાયું';

  @override
  String get condCloudy => 'વાદળછાયું';

  @override
  String get condFog => 'ધૂમ્મસ';

  @override
  String get condRime => 'થીજતું ધુમ્મસ';

  @override
  String get condLightDrizzle => 'હળવી ઝરમર';

  @override
  String get condDrizzle => 'હળવો વરસાદ';

  @override
  String get condDenseDrizzle => 'ગાઢ ઝરમર';

  @override
  String get condFreezingDrizzle => 'ફ્રીઝીંગ ડ્રીઝલ';

  @override
  String get condLightRain => 'હળવો વરસાદ';

  @override
  String get condRain => 'વરસાદ';

  @override
  String get condHeavyRain => 'ભારે વરસાદ';

  @override
  String get condFreezingRain => 'ફ્રીઝીંગ રેઈન';

  @override
  String get condLightSnow => 'હળવી હિમવર્ષા';

  @override
  String get condSnow => 'હિમવર્ષા';

  @override
  String get condHeavySnow => 'ભારે હિમવર્ષા';

  @override
  String get condSnowGrains => 'હિમકણ';

  @override
  String get condLightShowers => 'છૂટોછવાયો વરસાદ';

  @override
  String get condShowers => 'સામાન્ય વરસાદ';

  @override
  String get condViolentShowers => 'ભારે ઝાપટાં';

  @override
  String get condLightSnowShowers => 'છૂટીછવાઈ હિમવર્ષા';

  @override
  String get condSnowShowers => 'બરફ વર્ષા';

  @override
  String get condThunder => 'તોફાનો';

  @override
  String get condThunderHail => 'કરા સાથે વાવાઝોડું';

  @override
  String get sumSunny => 'તાપ';

  @override
  String get sumMostlySunny => 'મોટાભાગે તાપ';

  @override
  String get sumMostlyClear => 'મોટાભાગે ચોખ્ખું';

  @override
  String get sumPartlyCloudy => 'અંશતઃ વાદળછાયું';
}
