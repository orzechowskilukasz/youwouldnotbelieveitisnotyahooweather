// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get widgetSettings => 'ویجیٹ کی سیٹنگز';

  @override
  String get currentLocation => 'موجودہ مقام';

  @override
  String get addCity => 'شہر شامل کریں';

  @override
  String get editLocations => 'مقامات میں ترمیم کریں';

  @override
  String get myLocations => 'میرے مقامات';

  @override
  String get settings => 'سیٹنگز';

  @override
  String get noLocations => 'کوئی مقام منتخب نہیں ہے';

  @override
  String get on => 'آن';

  @override
  String get off => 'آف';

  @override
  String deleteLocation(Object name) {
    return 'حذف کریں: $name';
  }

  @override
  String get searchHint => 'شہر یا زپ کود درج کریں';

  @override
  String get noConnection => 'کنکشن نہیں ہے';

  @override
  String get close => 'بند کریں';

  @override
  String get done => 'ہو گیا';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get menu => 'مینو';

  @override
  String get tools => 'ٹولز';

  @override
  String get lowAccuracy => 'کم مقام کی درستگی';

  @override
  String get locationServicesOff => 'مقام کی سروسز غیرفعال ہیں';

  @override
  String get locationRationale =>
      'آپ کو مقامی پیشین گوئی فراہم کرنے کے لیے موسم کو آپ کے آلہ کے مقام تک رسائی درکار ہے';

  @override
  String get enableLocation => 'مقام آن کریں';

  @override
  String get allow => 'رسائی کی اجازت دیں';

  @override
  String get removeCurrentLocation => 'موجودہ مقام کا اشتراک کریں';

  @override
  String temperatureLabel(Object temp) {
    return 'موجودہ درجہ حرارت: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'آج کا زیادہ: $high, آج کا کم: $low';
  }

  @override
  String windChill(Object temp) {
    return 'ونڈ چِل $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author، ماخذ: ';
  }

  @override
  String get poweredByOpenMeteo => 'موسمی ڈیٹا: Open-Meteo';

  @override
  String get forecast => 'پیشن گوئی';

  @override
  String get forecastHeading => 'پیشین گوئی کی سرخی';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. زیادہ: $high. کم: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. زیادہ: $high. کم: $low. ترسیب کا امکان: $pop فیصد';
  }

  @override
  String get details => 'تفصیلات';

  @override
  String get feelsLike => 'محسوس ہوتا ہے گویا';

  @override
  String get humidity => 'نمی';

  @override
  String get visibility => 'مرئیت';

  @override
  String get uvIndex => 'UV اشاریہ';

  @override
  String get airQuality => 'ہوا کا معیار';

  @override
  String get uvLow => 'کم';

  @override
  String get uvModerate => 'معتدل';

  @override
  String get uvHigh => 'زیادہ';

  @override
  String get uvVeryHigh => 'بہت زیادہ';

  @override
  String get uvExtreme => 'انتہائی';

  @override
  String get aqiGood => 'اچھی';

  @override
  String get aqiFair => 'مناسب';

  @override
  String get aqiModerate => 'درمیانی';

  @override
  String get aqiPoor => 'خراب';

  @override
  String get aqiVeryPoor => 'بہت خراب';

  @override
  String get aqiExtremelyPoor => 'انتہائی خراب';

  @override
  String todayForecast(Object text) {
    return 'آج - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'آج رات - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'زیادہ سے زیادہ $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'کم سے کم $temp';
  }

  @override
  String get summaryWindLight => 'ہلکی، بدلتی ہوا۔';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir سمت سے ہوا، $low–$high $unit۔';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'ہوا $low–$high $unit۔';
  }

  @override
  String summaryPop(Object pop) {
    return 'بارش کا امکان $pop%۔';
  }

  @override
  String get precipitation => 'ترسیب';

  @override
  String get morning => 'صبح';

  @override
  String get afternoon => 'سہ پہر';

  @override
  String get evening => 'شام';

  @override
  String get night => 'رات';

  @override
  String get precipNext2h => 'اگلے 2 گھنٹوں میں بارش:';

  @override
  String get windPressure => 'ہوا اور دباؤ';

  @override
  String get wind => 'ہوا';

  @override
  String get pressure => 'باد پیما';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'ہوا: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'باد پیما: $value $unit.';
  }

  @override
  String get sunMoon => 'سورج اور چاند';

  @override
  String sunLabel(Object rise, Object set) {
    return 'طلوع آفتاب: $rise. غروب آفتاب: $set';
  }

  @override
  String get moonPhase0 => 'نیا چاند';

  @override
  String get moonPhase1 => 'بڑھتا ہلال';

  @override
  String get moonPhase2 => 'پہلی چوتھائی';

  @override
  String get moonPhase3 => 'بڑھتا چاند';

  @override
  String get moonPhase4 => 'پورا چاند';

  @override
  String get moonPhase5 => 'گھٹتا چاند';

  @override
  String get moonPhase6 => 'آخری چوتھائی';

  @override
  String get moonPhase7 => 'گھٹتا ہلال';

  @override
  String get map => 'نقشہ';

  @override
  String get mapHeading => 'نقشہ کی سرخی';

  @override
  String get radar => 'ریڈار';

  @override
  String get satellite => 'سیٹلائٹ';

  @override
  String get openFullMap => 'نقشہ پوری اسکرین پر کھولیں';

  @override
  String get radarScale => 'فی گھنٹہ 1 سے 12 ملی میٹر بارش کا پیمانہ';

  @override
  String alertsTitle(Object place) {
    return 'انتباہات – $place';
  }

  @override
  String alertSource(Object source) {
    return 'ماخذ: $source';
  }

  @override
  String get loadError =>
      'موسم حاصل نہیں ہو سکا۔\nاپنا انٹرنیٹ کنکشن چیک کریں۔';

  @override
  String get openPhotoPage => 'تصویر کا صفحہ کھولیں';

  @override
  String get openOpenMeteo => 'Open-Meteo کی ویب سائٹ کھولیں';

  @override
  String get tempUnit => 'اکائیاں';

  @override
  String get cellularLimits => 'سیلیولر ڈیٹا کی حدود';

  @override
  String get version => 'ورژن';

  @override
  String get dataWifiOnly => 'صرف Wi-Fi - سیلولر ڈیٹا نہیں';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB‎ فی دن';
  }

  @override
  String get dataUnlimited => 'لا محدود سیلولر ڈیٹا';

  @override
  String get cellularLimitsInfo =>
      'موبائل ڈیٹا پر پس منظر کی تصاویر کی ڈاؤن لوڈنگ محدود کرتا ہے۔';

  @override
  String get credits =>
      'موسمی ڈیٹا: Open-Meteo.com (CC BY 4.0). انتباہات: MeteoAlarm / NWS. نقشے: © OpenStreetMap, ریڈار: RainViewer, بادل: EUMETSAT. تصاویر: Flickr, Openverse, Wikimedia Commons — حقوق ان کے تخلیق کاروں کے ہیں۔';

  @override
  String get showPhoto => 'تصویر دکھائیں';

  @override
  String get showBackground => 'پس منظر دکھائیں';

  @override
  String get showHighLow => 'زیادہ سے زیادہ/کم سے کم درجہ حرارت دکھائیں';

  @override
  String get location => 'مقام';

  @override
  String get openAppAddPlace => 'ایپ کھولیں اور کوئی جگہ شامل کریں۔';

  @override
  String get createWidget => 'ویجیٹ بنائیں';

  @override
  String get noWidgets => 'اپنی ہوم اسکرین پر ایک موسم ویجیٹ شامل کریں';

  @override
  String get widgetClock => 'گھڑی کے ساتھ Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ایپ کھولیں';

  @override
  String get condSunny => 'دھوپ والا';

  @override
  String get condClear => 'صاف';

  @override
  String get condMostlySunny => 'بہت زیادہ دھوپ والا';

  @override
  String get condMostlyClear => 'زیادہ تر صاف';

  @override
  String get condPartlyCloudy => 'جزوی طور پر ابر آلود';

  @override
  String get condCloudy => 'ابر آلود';

  @override
  String get condFog => 'دھند';

  @override
  String get condRime => 'جمنے والی دھند';

  @override
  String get condLightDrizzle => 'ہلکی بوندا باندی';

  @override
  String get condDrizzle => 'پھوار';

  @override
  String get condDenseDrizzle => 'گھنی بوندا باندی';

  @override
  String get condFreezingDrizzle => 'جمتی ہوئی پھوار';

  @override
  String get condLightRain => 'ہلکی بارش';

  @override
  String get condRain => 'بارش';

  @override
  String get condHeavyRain => 'تیز بارش';

  @override
  String get condFreezingRain => 'جمتی ہوئی بارش';

  @override
  String get condLightSnow => 'ہلکی برف باری';

  @override
  String get condSnow => 'برف';

  @override
  String get condHeavySnow => 'شدید برفباری';

  @override
  String get condSnowGrains => 'برف کے دانے';

  @override
  String get condLightShowers => 'بکھری ہوئی پھوار';

  @override
  String get condShowers => 'بوچھاڑیں';

  @override
  String get condViolentShowers => 'شدید بوچھاڑیں';

  @override
  String get condLightSnowShowers => 'بکھری ہوئی برفانی پھوار';

  @override
  String get condSnowShowers => 'برفانی پھوار';

  @override
  String get condThunder => 'گرج چمک کے ساتھ طوفان';

  @override
  String get condThunderHail => 'اولوں کے ساتھ گرج چمک';

  @override
  String get sumSunny => 'دھوپ والا';

  @override
  String get sumMostlySunny => 'بہت زیادہ دھوپ والا';

  @override
  String get sumMostlyClear => 'زیادہ تر صاف';

  @override
  String get sumPartlyCloudy => 'جزوی طور پر ابر آلود';
}
