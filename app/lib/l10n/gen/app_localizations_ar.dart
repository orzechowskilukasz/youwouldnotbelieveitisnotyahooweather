// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get widgetSettings => 'إعدادات عنصر واجهة المستخدم';

  @override
  String get currentLocation => 'الموقع الحالي';

  @override
  String get addCity => 'إضافة مدينة';

  @override
  String get editLocations => 'تحرير المواقع';

  @override
  String get myLocations => 'مواقعي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get noLocations => 'لم يتم تحديد مواقع';

  @override
  String get on => 'قيد التشغيل';

  @override
  String get off => 'متوقف عن التشغيل';

  @override
  String deleteLocation(Object name) {
    return 'حذف: $name';
  }

  @override
  String get searchHint => 'أدخل المدينة أو الرمز البريدي';

  @override
  String get noConnection => 'لا يوجد اتصال';

  @override
  String get close => 'إغلاق';

  @override
  String get done => 'تم';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get menu => 'القائمة';

  @override
  String get tools => 'الأدوات';

  @override
  String get lowAccuracy => 'دقة الموقع منخفضة';

  @override
  String get locationServicesOff => 'خدمات الموقع معطلة';

  @override
  String get locationRationale =>
      'يحتاج تطبيق الطقس إلى الوصول إلى موقع جهازك لتوفير توقعات الطقس المحلية';

  @override
  String get enableLocation => 'تشغيل الموقع';

  @override
  String get allow => 'السماح بالوصول';

  @override
  String get removeCurrentLocation => 'إزالة الموقع الحالي';

  @override
  String temperatureLabel(Object temp) {
    return 'درجة الحرارة الحالية: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'الحرارة العظمى اليوم: $high, الحرارة الصغرى اليوم: $low';
  }

  @override
  String windChill(Object temp) {
    return 'تبريد الرياح $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author، المصدر: ';
  }

  @override
  String get poweredByOpenMeteo => 'بيانات الطقس: Open-Meteo';

  @override
  String get forecast => 'التوقعات';

  @override
  String get forecastHeading => 'اتجاه التوقعات';

  @override
  String get fiveDays => '5 أيام';

  @override
  String get tenDays => '10 أيام';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. العظمى: $high. الصغرى: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. العظمى: $high. الصغرى: $low. فرصة هطول الأمطار: $pop بالمائة';
  }

  @override
  String get details => 'تفاصيل';

  @override
  String get feelsLike => 'تبدو كـ';

  @override
  String get humidity => 'الرطوبة';

  @override
  String get visibility => 'مستوى الرؤية';

  @override
  String get uvIndex => 'مؤشر UV';

  @override
  String get airQuality => 'جودة الهواء';

  @override
  String get uvLow => 'منخفض';

  @override
  String get uvModerate => 'معتدل';

  @override
  String get uvHigh => 'مرتفع';

  @override
  String get uvVeryHigh => 'مرتفع جدًا';

  @override
  String get uvExtreme => 'شديد';

  @override
  String get aqiGood => 'جيدة';

  @override
  String get aqiFair => 'مقبولة';

  @override
  String get aqiModerate => 'متوسطة';

  @override
  String get aqiPoor => 'رديئة';

  @override
  String get aqiVeryPoor => 'رديئة جدًا';

  @override
  String get aqiExtremelyPoor => 'رديئة للغاية';

  @override
  String todayForecast(Object text) {
    return 'اليوم - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'الليلة - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'العظمى $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'الصغرى $temp';
  }

  @override
  String get summaryWindLight => 'رياح خفيفة متغيرة الاتجاه.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'رياح من الاتجاه $dir، $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'رياح $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'احتمال الهطول $pop%.';
  }

  @override
  String get precipitation => 'الهطول';

  @override
  String get morning => 'صباحًا';

  @override
  String get afternoon => 'بعد الظهيرة';

  @override
  String get evening => 'مساءً';

  @override
  String get night => 'الليل';

  @override
  String get precipNext2h => 'الهطول خلال الساعتين القادمتين:';

  @override
  String get windPressure => 'الرياح والضغط';

  @override
  String get wind => 'رياح';

  @override
  String get pressure => 'البارومتر';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'الرياح: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'البارومتر: $value $unit.';
  }

  @override
  String get sunMoon => 'الشمس والقمر';

  @override
  String sunLabel(Object rise, Object set) {
    return 'الشروق: $rise. الغروب: $set';
  }

  @override
  String get moonPhase0 => 'محاق';

  @override
  String get moonPhase1 => 'هلال متزايد';

  @override
  String get moonPhase2 => 'تربيع أول';

  @override
  String get moonPhase3 => 'أحدب متزايد';

  @override
  String get moonPhase4 => 'بدر';

  @override
  String get moonPhase5 => 'أحدب متناقص';

  @override
  String get moonPhase6 => 'تربيع أخير';

  @override
  String get moonPhase7 => 'هلال متناقص';

  @override
  String get map => 'خريطة';

  @override
  String get mapHeading => 'اتجاه الخريطة';

  @override
  String get radar => 'رادار';

  @override
  String get satellite => 'قمر صناعي';

  @override
  String get openFullMap => 'فتح الخريطة بملء الشاشة';

  @override
  String get radarScale => 'مقياس الهطول من 1 إلى 12 ملم في الساعة';

  @override
  String alertsTitle(Object place) {
    return 'تنبيهات – $place';
  }

  @override
  String alertSource(Object source) {
    return 'المصدر: $source';
  }

  @override
  String get loadError =>
      'تعذّر الحصول على حالة الطقس.\nتحقق من اتصالك بالإنترنت.';

  @override
  String get openPhotoPage => 'فتح صفحة الصورة';

  @override
  String get openOpenMeteo => 'فتح موقع Open-Meteo';

  @override
  String get tempUnit => 'الوحدات';

  @override
  String get cellularLimits => 'حدود البيانات الخليوية';

  @override
  String get version => 'الإصدار';

  @override
  String get dataWifiOnly => 'Wi-Fi فقط - لا توجد بيانات خليوية';

  @override
  String dataPerDay(Object mb) {
    return '$mb ميجابايت في اليوم';
  }

  @override
  String get dataUnlimited => 'بيانات خليوية غير محدودة';

  @override
  String get cellularLimitsInfo =>
      'يحدّ من تنزيل صور الخلفية عبر بيانات الجوال.';

  @override
  String get credits =>
      'بيانات الطقس: Open-Meteo.com (CC BY 4.0). التنبيهات: MeteoAlarm / NWS. الخرائط: © OpenStreetMap, الرادار: RainViewer, السحب: EUMETSAT. الصور: Flickr, Openverse, Wikimedia Commons — الحقوق محفوظة لأصحابها.';

  @override
  String get showPhoto => 'إظهار الصورة';

  @override
  String get showBackground => 'إظهار الخلفية';

  @override
  String get showHighLow => 'إظهار درجة الحرارة العظمى/الصغرى';

  @override
  String get location => 'الموقع';

  @override
  String get openAppAddPlace => 'افتح التطبيق وأضف مكانًا.';

  @override
  String get createWidget => 'إنشاء عنصر واجهة مستخدم';

  @override
  String get noWidgets => 'إضافة عنصر الواجهة للطقس إلى الشاشة الرئيسية';

  @override
  String get widgetClock => 'Pogoda مع ساعة';

  @override
  String get widgetEmpty => 'افتح تطبيق Pogoda';

  @override
  String get condSunny => 'مشمس';

  @override
  String get condClear => 'صافٍ';

  @override
  String get condMostlySunny => 'مشمس غالبًا';

  @override
  String get condMostlyClear => 'صافٍ غالبًا';

  @override
  String get condPartlyCloudy => 'غائم جزئيًا';

  @override
  String get condCloudy => 'غائم';

  @override
  String get condFog => 'ضباب';

  @override
  String get condRime => 'ضباب متجمد';

  @override
  String get condLightDrizzle => 'رذاذ خفيف';

  @override
  String get condDrizzle => 'رذاذ';

  @override
  String get condDenseDrizzle => 'رذاذ كثيف';

  @override
  String get condFreezingDrizzle => 'رذاذ متجمد';

  @override
  String get condLightRain => 'مطر خفيف';

  @override
  String get condRain => 'مطر';

  @override
  String get condHeavyRain => 'مطر غزير';

  @override
  String get condFreezingRain => 'أمطار متجمدة';

  @override
  String get condLightSnow => 'ثلج خفيف';

  @override
  String get condSnow => 'ثلوج';

  @override
  String get condHeavySnow => 'ثلوج كثيفة';

  @override
  String get condSnowGrains => 'حبيبات ثلجية';

  @override
  String get condLightShowers => 'زخات مطر متفرقة';

  @override
  String get condShowers => 'زخات مطر';

  @override
  String get condViolentShowers => 'زخات غزيرة';

  @override
  String get condLightSnowShowers => 'زخات ثلجية متفرقة';

  @override
  String get condSnowShowers => 'زخات ثلجية';

  @override
  String get condThunder => 'عواصف رعدية';

  @override
  String get condThunderHail => 'عاصفة رعدية مع برد';

  @override
  String get sumSunny => 'مشمس';

  @override
  String get sumMostlySunny => 'مشمس غالبًا';

  @override
  String get sumMostlyClear => 'صافٍ غالبًا';

  @override
  String get sumPartlyCloudy => 'غائم جزئيًا';
}
