// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get widgetSettings => 'উইজেট সেটিংস';

  @override
  String get currentLocation => 'বর্তমান অবস্থান';

  @override
  String get addCity => 'শহর যোগ করুন';

  @override
  String get editLocations => 'অবস্থান সম্পাদন করুন';

  @override
  String get myLocations => 'আমার অবস্থান';

  @override
  String get settings => 'সেটিংস';

  @override
  String get noLocations => 'কোনো অবস্থান নির্বাচন করা হয় নি';

  @override
  String get on => 'চালু';

  @override
  String get off => 'বন্ধ';

  @override
  String deleteLocation(Object name) {
    return 'মুছুন: $name';
  }

  @override
  String get searchHint => 'শহরটি বা জিপ কোড জানান:';

  @override
  String get noConnection => 'কোনো সংযোগ নেই।';

  @override
  String get close => 'বন্ধ';

  @override
  String get done => 'সম্পন্ন হয়েছে';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get menu => 'মেনু';

  @override
  String get tools => 'টুলস';

  @override
  String get lowAccuracy => 'অবস্থানের নির্ভুলতা কম';

  @override
  String get locationServicesOff => 'অবস্থানের পরিষেবা অক্ষম করা আছে';

  @override
  String get locationRationale =>
      'আপনাকে স্থানীয় পূর্বাভাস জানাতে আবহাওয়ার আপনার ডিভাইসের অবস্থান জানা দরকার';

  @override
  String get enableLocation => 'অবস্থান চালু করুন';

  @override
  String get allow => 'জানার অনুমতি দিন';

  @override
  String get removeCurrentLocation => 'বর্তমান অবস্থান সরিয়ে দিন';

  @override
  String temperatureLabel(Object temp) {
    return 'বর্তমান তাপমান: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'আজকের সর্বাধিক: $high, আজকের সর্বনিম্: $low';
  }

  @override
  String windChill(Object temp) {
    return 'হিমেল হাওয়া$temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, উৎস: ';
  }

  @override
  String get poweredByOpenMeteo => 'আবহাওয়ার ডেটা: Open-Meteo';

  @override
  String get forecast => 'পূর্বাভাস';

  @override
  String get forecastHeading => 'পূর্বাভাসের শিরোনাম';

  @override
  String get fiveDays => '5দিন';

  @override
  String get tenDays => '10দিন';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. সর্বোচ্চ: $high. সর্বনিম্ন: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. সর্বোচ্চ: $high. সর্বনিম্ন: $low.বৃষ্টির সম্ভাবান: $pop শতাংশ';
  }

  @override
  String get details => 'বিশদ';

  @override
  String get feelsLike => 'এর মত';

  @override
  String get humidity => 'আর্দ্রতা';

  @override
  String get visibility => 'দৃশ্যমানতা';

  @override
  String get uvIndex => 'অতিবেগুনী সূচক';

  @override
  String get airQuality => 'বাতাসের মান';

  @override
  String get uvLow => 'কম';

  @override
  String get uvModerate => 'মাঝারি';

  @override
  String get uvHigh => 'বেশি';

  @override
  String get uvVeryHigh => 'খুব বেশি';

  @override
  String get uvExtreme => 'অতিরিক্ত';

  @override
  String get aqiGood => 'ভালো';

  @override
  String get aqiFair => 'মোটামুটি';

  @override
  String get aqiModerate => 'মাঝারি';

  @override
  String get aqiPoor => 'খারাপ';

  @override
  String get aqiVeryPoor => 'খুব খারাপ';

  @override
  String get aqiExtremelyPoor => 'অত্যন্ত খারাপ';

  @override
  String todayForecast(Object text) {
    return 'আজ - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'আজ রাত্রে - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'সর্বোচ্চ $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'সর্বনিম্ন $temp';
  }

  @override
  String get summaryWindLight => 'হালকা, পরিবর্তনশীল বাতাস।';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir দিক থেকে বাতাস, $low–$high $unit।';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'বাতাস $low–$high $unit।';
  }

  @override
  String summaryPop(Object pop) {
    return 'বৃষ্টিপাতের সম্ভাবনা $pop%।';
  }

  @override
  String get precipitation => 'বৃষ্টি';

  @override
  String get morning => 'সকাল';

  @override
  String get afternoon => 'দুপুর';

  @override
  String get evening => 'বিকাল';

  @override
  String get night => 'রাত্রি';

  @override
  String get precipNext2h => 'পরবর্তী ২ ঘণ্টায় বৃষ্টিপাত:';

  @override
  String get windPressure => 'বায়ু & চাপ';

  @override
  String get wind => 'বাতাস';

  @override
  String get pressure => 'ব্যারোমিটার';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'বাতাস: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'ব্যারোমিটার: $value $unit.';
  }

  @override
  String get sunMoon => 'সূর্য চন্দ্র';

  @override
  String sunLabel(Object rise, Object set) {
    return 'সূর্যোদয়: $rise.সূর্যাস্ত: $set';
  }

  @override
  String get moonPhase0 => 'অমাবস্যা';

  @override
  String get moonPhase1 => 'শুক্লপক্ষের বাঁকা চাঁদ';

  @override
  String get moonPhase2 => 'প্রথম পাদ';

  @override
  String get moonPhase3 => 'শুক্লপক্ষের কুঁজো চাঁদ';

  @override
  String get moonPhase4 => 'পূর্ণিমা';

  @override
  String get moonPhase5 => 'কৃষ্ণপক্ষের কুঁজো চাঁদ';

  @override
  String get moonPhase6 => 'শেষ পাদ';

  @override
  String get moonPhase7 => 'কৃষ্ণপক্ষের বাঁকা চাঁদ';

  @override
  String get map => 'মানচিত্র';

  @override
  String get mapHeading => 'মানচিত্রের শিরোনাম';

  @override
  String get radar => 'রাডার';

  @override
  String get satellite => 'উপগ্রহ';

  @override
  String get openFullMap => 'পূর্ণ স্ক্রিনে মানচিত্র খুলুন';

  @override
  String get radarScale =>
      'প্রতি ঘণ্টায় ১ থেকে ১২ মিলিমিটার বৃষ্টিপাতের স্কেল';

  @override
  String alertsTitle(Object place) {
    return 'সতর্কীকরণ – $place';
  }

  @override
  String alertSource(Object source) {
    return 'উৎস: $source';
  }

  @override
  String get loadError =>
      'আবহাওয়া পাওয়া যাচ্ছে না।\nআপনার ইন্টারনেট সংযোগ পরীক্ষা করুন।';

  @override
  String get openPhotoPage => 'ছবির পৃষ্ঠা খুলুন';

  @override
  String get openOpenMeteo => 'Open-Meteo ওয়েবসাইট খুলুন';

  @override
  String get tempUnit => 'ইউনিট';

  @override
  String get cellularLimits => 'সেলুলার ডেটা সীমা';

  @override
  String get version => 'সংস্করণ';

  @override
  String get dataWifiOnly => 'শুধু ওয়াই-ফাই -সেলুলার ডেটা নয়৷';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB প্রতি দিন';
  }

  @override
  String get dataUnlimited => 'সীমাহীন সেলুলার ডেটা';

  @override
  String get cellularLimitsInfo =>
      'মোবাইল ডেটায় পটভূমির ছবি ডাউনলোড সীমিত করে।';

  @override
  String get credits =>
      'আবহাওয়ার ডেটা: Open-Meteo.com (CC BY 4.0). সতর্কতা: MeteoAlarm / NWS. মানচিত্র: © OpenStreetMap, রাডার: RainViewer, মেঘ: EUMETSAT. ছবি: Flickr, Openverse, Wikimedia Commons — স্বত্ব লেখকদের।';

  @override
  String get showPhoto => 'ছবি দেখান';

  @override
  String get showBackground => 'পটভূমি দেখান';

  @override
  String get showHighLow => 'সর্বাধিক/সর্বনিম্ন তাপমান দেখান';

  @override
  String get location => 'অবস্থান';

  @override
  String get openAppAddPlace => 'অ্যাপটি খুলুন এবং একটি জায়গা যোগ করুন।';

  @override
  String get createWidget => 'উইজেট তৈরি করুন';

  @override
  String get noWidgets => 'আপনার হোম স্ক্রীনে একটা আবহাওয়ার উইজেট যোগ করুন';

  @override
  String get widgetClock => 'ঘড়ি সহ Pogoda';

  @override
  String get widgetEmpty => 'Pogoda অ্যাপটি খুলুন';

  @override
  String get condSunny => 'রৌদ্রোজ্জ্বল';

  @override
  String get condClear => 'নির্মেঘ';

  @override
  String get condMostlySunny => 'অধিকাংশ রৌদ্রোজ্জ্বল';

  @override
  String get condMostlyClear => 'অধিকাংশ নির্মেঘ';

  @override
  String get condPartlyCloudy => 'আংশিক মেঘলা';

  @override
  String get condCloudy => 'মেঘলা';

  @override
  String get condFog => 'কুয়াশা';

  @override
  String get condRime => 'জমাট কুয়াশা';

  @override
  String get condLightDrizzle => 'হালকা গুঁড়ি গুঁড়ি বৃষ্টি';

  @override
  String get condDrizzle => 'গুঁড়ি বৃষ্টি';

  @override
  String get condDenseDrizzle => 'ঘন গুঁড়ি গুঁড়ি বৃষ্টি';

  @override
  String get condFreezingDrizzle => 'অত্যন্ত ঠান্ডা গুঁড়ি বৃষ্টি';

  @override
  String get condLightRain => 'হালকা বৃষ্টি';

  @override
  String get condRain => 'বৃষ্টি';

  @override
  String get condHeavyRain => 'প্রচন্ড বৃষ্টি';

  @override
  String get condFreezingRain => 'অত্যন্ত ঠান্ডা বৃষ্টি';

  @override
  String get condLightSnow => 'হালকা তুষারপাত';

  @override
  String get condSnow => 'বরফ';

  @override
  String get condHeavySnow => 'প্রবল তুষারপাত';

  @override
  String get condSnowGrains => 'তুষারকণা';

  @override
  String get condLightShowers => 'ইতস্তত বৃষ্টি';

  @override
  String get condShowers => 'বৃষ্টি';

  @override
  String get condViolentShowers => 'প্রবল ঝড়বৃষ্টি';

  @override
  String get condLightSnowShowers => 'ইতস্তত তুষার বৃষ্টি';

  @override
  String get condSnowShowers => 'তুষার পাত';

  @override
  String get condThunder => 'বজ্রবিদ্যুত সহ ঝড়বৃষ্টি';

  @override
  String get condThunderHail => 'শিলাবৃষ্টিসহ বজ্রঝড়';

  @override
  String get sumSunny => 'রৌদ্রোজ্জ্বল';

  @override
  String get sumMostlySunny => 'অধিকাংশ রৌদ্রোজ্জ্বল';

  @override
  String get sumMostlyClear => 'অধিকাংশ নির্মেঘ';

  @override
  String get sumPartlyCloudy => 'আংশিক মেঘলা';
}
