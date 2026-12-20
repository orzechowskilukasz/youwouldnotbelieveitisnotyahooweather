// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get widgetSettings => 'הגדרות רכיב גרפי';

  @override
  String get currentLocation => 'מיקום נוכחי';

  @override
  String get addCity => 'הוסף עיר';

  @override
  String get editLocations => 'ערוך מיקומים';

  @override
  String get myLocations => 'המיקומים שלי';

  @override
  String get settings => 'הגדרות';

  @override
  String get noLocations => 'לא נבחרו מיקומים';

  @override
  String get on => 'פועל';

  @override
  String get off => 'מופסק';

  @override
  String deleteLocation(Object name) {
    return 'מחק: $name';
  }

  @override
  String get searchHint => 'הזן את העיר או המיקוד';

  @override
  String get noConnection => 'אין חיבור';

  @override
  String get close => 'סגור';

  @override
  String get done => 'סיום';

  @override
  String get retry => 'נסה שוב';

  @override
  String get menu => 'תפריט';

  @override
  String get tools => 'כלים';

  @override
  String get lowAccuracy => 'רמת דיוק נמוכה של מיקום';

  @override
  String get locationServicesOff => 'שירותי המיקום אינם זמינים';

  @override
  String get locationRationale =>
      'היישום \'מזג אוויר\' זקוק לגישה למיקום מכשירך כדי לספק לך תחזית מקומית';

  @override
  String get enableLocation => 'הפעל את שירות המיקום';

  @override
  String get allow => 'אפשר גישה';

  @override
  String get removeCurrentLocation => 'הסר מיקום נוכחי';

  @override
  String temperatureLabel(Object temp) {
    return 'טמפרטורה נוכחית: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'טמפ\' גבוהה להיום: $high, טמפ\' נמוכה להיום: $low';
  }

  @override
  String windChill(Object temp) {
    return 'רוח קרה $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, מקור: ';
  }

  @override
  String get poweredByOpenMeteo => 'נתוני מזג אוויר: Open-Meteo';

  @override
  String get forecast => 'תחזית';

  @override
  String get forecastHeading => 'כותרת תחזית';

  @override
  String get fiveDays => '5 ימים';

  @override
  String get tenDays => '10 ימים';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. טמפ\' גבוהה: $high. טמפ\' נמוכה: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. טמפ\' גבוהה: $high. טמפ\' נמוכה: $low. סיכוי לממטרים: $pop אחוזים';
  }

  @override
  String get details => 'פרטים';

  @override
  String get feelsLike => 'הרגשה של';

  @override
  String get humidity => 'לחות';

  @override
  String get visibility => 'ראות';

  @override
  String get uvIndex => 'מדד UV';

  @override
  String get airQuality => 'איכות אוויר';

  @override
  String get uvLow => 'נמוך';

  @override
  String get uvModerate => 'מתון';

  @override
  String get uvHigh => 'גבוה';

  @override
  String get uvVeryHigh => 'גבוה מאוד';

  @override
  String get uvExtreme => 'קיצוני';

  @override
  String get aqiGood => 'טובה';

  @override
  String get aqiFair => 'סבירה';

  @override
  String get aqiModerate => 'בינונית';

  @override
  String get aqiPoor => 'ירודה';

  @override
  String get aqiVeryPoor => 'ירודה מאוד';

  @override
  String get aqiExtremelyPoor => 'ירודה ביותר';

  @override
  String todayForecast(Object text) {
    return 'היום - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'הלילה - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'מקסימום $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'מינימום $temp';
  }

  @override
  String get summaryWindLight => 'רוח חלשה ומשתנה.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'רוח מכיוון $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'רוח $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'סיכוי למשקעים $pop%.';
  }

  @override
  String get precipitation => 'משקעים';

  @override
  String get morning => 'בוקר';

  @override
  String get afternoon => 'אחה\"צ';

  @override
  String get evening => 'ערב';

  @override
  String get night => 'לילה';

  @override
  String get precipNext2h => 'משקעים בשעתיים הקרובות:';

  @override
  String get windPressure => 'רוח ולחץ אטמוספירי';

  @override
  String get wind => 'רוח';

  @override
  String get pressure => 'ברומטר';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'רוח: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'ברומטר: $value $unit.';
  }

  @override
  String get sunMoon => 'שמש וירח';

  @override
  String sunLabel(Object rise, Object set) {
    return 'זריחה: $rise. שקיעה: $set';
  }

  @override
  String get moonPhase0 => 'מולד';

  @override
  String get moonPhase1 => 'סהר מתמלא';

  @override
  String get moonPhase2 => 'רבע ראשון';

  @override
  String get moonPhase3 => 'ירח מתמלא';

  @override
  String get moonPhase4 => 'ירח מלא';

  @override
  String get moonPhase5 => 'ירח מתמעט';

  @override
  String get moonPhase6 => 'רבע אחרון';

  @override
  String get moonPhase7 => 'סהר מתמעט';

  @override
  String get map => 'מפה';

  @override
  String get mapHeading => 'כותרת מפה';

  @override
  String get radar => 'מכ\"ם';

  @override
  String get satellite => 'לוויין';

  @override
  String get openFullMap => 'פתיחת המפה במסך מלא';

  @override
  String get radarScale => 'סולם משקעים מ־1 עד 12 מילימטר לשעה';

  @override
  String alertsTitle(Object place) {
    return 'התראות – $place';
  }

  @override
  String alertSource(Object source) {
    return 'מקור: $source';
  }

  @override
  String get loadError =>
      'לא ניתן לקבל את מזג האוויר.\nבדקו את החיבור לאינטרנט.';

  @override
  String get openPhotoPage => 'פתיחת דף התמונה';

  @override
  String get openOpenMeteo => 'פתיחת האתר של Open-Meteo';

  @override
  String get tempUnit => 'יחידות';

  @override
  String get cellularLimits => 'הגבלות נתונים סלולריים';

  @override
  String get version => 'גרסה';

  @override
  String get dataWifiOnly => 'Wi-Fi בלבד - ללא נתונים סלולריים';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB ביום';
  }

  @override
  String get dataUnlimited => 'נתונים סלולריים ללא הגבלה';

  @override
  String get cellularLimitsInfo => 'מגביל הורדת תמונות רקע בחבילת הגלישה.';

  @override
  String get credits =>
      'נתוני מזג אוויר: Open-Meteo.com (CC BY 4.0). התרעות: MeteoAlarm / NWS. מפות: © OpenStreetMap, מכ״ם: RainViewer, עננים: EUMETSAT. תמונות: Flickr, Openverse, Wikimedia Commons — הזכויות שמורות ליוצרים.';

  @override
  String get showPhoto => 'הצגת תמונה';

  @override
  String get showBackground => 'הצג רקע';

  @override
  String get showHighLow => 'הצג טמפרטורה מקסימלית/מינימלית';

  @override
  String get location => 'מיקום';

  @override
  String get openAppAddPlace => 'פתחו את האפליקציה והוסיפו מקום.';

  @override
  String get createWidget => 'צור רכיב גרפי';

  @override
  String get noWidgets => 'הוסף רכיב גרפי של מזג האוויר למסך הבית שלך';

  @override
  String get widgetClock => 'Pogoda עם שעון';

  @override
  String get widgetEmpty => 'פתחו את האפליקציה Pogoda';

  @override
  String get condSunny => 'שטוף-שמש';

  @override
  String get condClear => 'בהיר';

  @override
  String get condMostlySunny => 'לרוב שטוף שמש';

  @override
  String get condMostlyClear => 'לרוב בהיר';

  @override
  String get condPartlyCloudy => 'מעונן חלקית';

  @override
  String get condCloudy => 'מעונן';

  @override
  String get condFog => 'ערפל';

  @override
  String get condRime => 'ערפל קופא';

  @override
  String get condLightDrizzle => 'טפטוף קל';

  @override
  String get condDrizzle => 'טפטוף';

  @override
  String get condDenseDrizzle => 'טפטוף כבד';

  @override
  String get condFreezingDrizzle => 'גשם קל קפוא';

  @override
  String get condLightRain => 'גשם קל';

  @override
  String get condRain => 'גשם';

  @override
  String get condHeavyRain => 'גשם כבד';

  @override
  String get condFreezingRain => 'גשם קפוא';

  @override
  String get condLightSnow => 'שלג קל';

  @override
  String get condSnow => 'שלג';

  @override
  String get condHeavySnow => 'שלג כבד';

  @override
  String get condSnowGrains => 'גרגירי שלג';

  @override
  String get condLightShowers => 'ממטרים פזורים';

  @override
  String get condShowers => 'ממטרים';

  @override
  String get condViolentShowers => 'ממטרים עזים';

  @override
  String get condLightSnowShowers => 'ממטרי שלג פזורים';

  @override
  String get condSnowShowers => 'ממטרי שלג';

  @override
  String get condThunder => 'סופות רעמים';

  @override
  String get condThunderHail => 'סופת רעמים עם ברד';

  @override
  String get sumSunny => 'שטוף-שמש';

  @override
  String get sumMostlySunny => 'לרוב שטוף שמש';

  @override
  String get sumMostlyClear => 'לרוב בהיר';

  @override
  String get sumPartlyCloudy => 'מעונן חלקית';
}
