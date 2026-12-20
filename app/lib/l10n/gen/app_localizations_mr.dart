// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get widgetSettings => 'विजेट सेटिंग्ज';

  @override
  String get currentLocation => 'साधायचे ठिकाण';

  @override
  String get addCity => 'शहराचे नाव समाविष्ट करा';

  @override
  String get editLocations => 'ठिकाणे संपादित करा';

  @override
  String get myLocations => 'माझी ठिकाणे';

  @override
  String get settings => 'सेटिंग्ज';

  @override
  String get noLocations => 'कोणतेही ठिकाण निवडले नाही';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String deleteLocation(Object name) {
    return 'हटवा: $name';
  }

  @override
  String get searchHint => 'शहराचे नाव किंवा ZIP कोड प्रविष्ट करा';

  @override
  String get noConnection => 'कोणतीही जोडणी नाही';

  @override
  String get close => 'बंद करा';

  @override
  String get done => 'पूर्ण झाले';

  @override
  String get retry => 'पुन्हा प्रयत्न करा';

  @override
  String get menu => 'मेनू';

  @override
  String get tools => 'साधने';

  @override
  String get lowAccuracy => 'स्थान अचूकता कमी आहे';

  @override
  String get locationServicesOff => 'स्थान सेवा अक्षम आहेत';

  @override
  String get locationRationale =>
      'आपला स्थानिक अंदाज देण्यासाठी हवामान अनुप्रयोगास आपल्या ठिकाणाचा वापर करण्याची आवश्यकता आहे';

  @override
  String get enableLocation => 'ठिकाण चालू करा';

  @override
  String get allow => 'प्रवेश अनुमती द्या';

  @override
  String get removeCurrentLocation => 'सध्याचे स्थान काढून टाका';

  @override
  String temperatureLabel(Object temp) {
    return 'सध्याचे तापमान: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'आजचे सर्वाधिक: $high, आजचे सर्वात कमी: $low';
  }

  @override
  String windChill(Object temp) {
    return 'वाऱ्याचा थंड प्रभाव $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, स्रोत: ';
  }

  @override
  String get poweredByOpenMeteo => 'हवामान डेटा: Open-Meteo';

  @override
  String get forecast => 'अंदाज';

  @override
  String get forecastHeading => 'अंदाज हेडिंग';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. सर्वाधिक: $high. कमी: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. सर्वाधिक: $high. कमी: $low. पर्जन्यमानाची शक्यता: $pop टक्के';
  }

  @override
  String get details => 'तपशील';

  @override
  String get feelsLike => 'असे वाटते';

  @override
  String get humidity => 'आर्द्रता';

  @override
  String get visibility => 'दृश्यमानता';

  @override
  String get uvIndex => 'UV अनुक्रमणिका';

  @override
  String get airQuality => 'हवेची गुणवत्ता';

  @override
  String get uvLow => 'कमी';

  @override
  String get uvModerate => 'मध्यम';

  @override
  String get uvHigh => 'तीव्र';

  @override
  String get uvVeryHigh => 'अत्यंत तीव्र';

  @override
  String get uvExtreme => 'कमाल';

  @override
  String get aqiGood => 'चांगली';

  @override
  String get aqiFair => 'बरी';

  @override
  String get aqiModerate => 'मध्यम';

  @override
  String get aqiPoor => 'खराब';

  @override
  String get aqiVeryPoor => 'खूप खराब';

  @override
  String get aqiExtremelyPoor => 'अत्यंत खराब';

  @override
  String todayForecast(Object text) {
    return 'आज - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'आज रात्री - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'कमाल $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'किमान $temp';
  }

  @override
  String get summaryWindLight => 'हलका, बदलता वारा.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir दिशेकडून वारा, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'वारा $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'पर्जन्याची शक्यता $pop%.';
  }

  @override
  String get precipitation => 'पर्जन्यवृष्टी';

  @override
  String get morning => 'सकाळी';

  @override
  String get afternoon => 'दुपारी';

  @override
  String get evening => 'संध्याकाळी';

  @override
  String get night => 'रात्री';

  @override
  String get precipNext2h => 'पुढील 2 तासांत पर्जन्य:';

  @override
  String get windPressure => 'वारा आणि जोर';

  @override
  String get wind => 'वारा';

  @override
  String get pressure => 'वायुभारमापक';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'वारा: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'वायुभारमापक: $value $unit.';
  }

  @override
  String get sunMoon => 'सूर्य आणि चंद्र';

  @override
  String sunLabel(Object rise, Object set) {
    return 'सूर्योदय: $rise. सूर्यास्त: $set';
  }

  @override
  String get moonPhase0 => 'अमावस्या';

  @override
  String get moonPhase1 => 'वाढती चंद्रकोर';

  @override
  String get moonPhase2 => 'प्रथम चतुर्थांश';

  @override
  String get moonPhase3 => 'वाढता चंद्र';

  @override
  String get moonPhase4 => 'पौर्णिमा';

  @override
  String get moonPhase5 => 'क्षीण होणारा चंद्र';

  @override
  String get moonPhase6 => 'अंतिम चतुर्थांश';

  @override
  String get moonPhase7 => 'क्षीण होणारी चंद्रकोर';

  @override
  String get map => 'नकाशा';

  @override
  String get mapHeading => 'नकाशा हेडिंग';

  @override
  String get radar => 'रडार';

  @override
  String get satellite => 'उपग्रह';

  @override
  String get openFullMap => 'नकाशा पूर्ण स्क्रीनवर उघडा';

  @override
  String get radarScale => 'ताशी 1 ते 12 मिलिमीटर पर्जन्याचे प्रमाण';

  @override
  String alertsTitle(Object place) {
    return 'अलर्ट् – $place';
  }

  @override
  String alertSource(Object source) {
    return 'स्रोत: $source';
  }

  @override
  String get loadError =>
      'हवामान मिळू शकले नाही.\nतुमचे इंटरनेट कनेक्शन तपासा.';

  @override
  String get openPhotoPage => 'फोटोचे पेज उघडा';

  @override
  String get openOpenMeteo => 'Open-Meteo वेबसाइट उघडा';

  @override
  String get tempUnit => 'युनिट्स';

  @override
  String get cellularLimits => 'सेल्युलर डेटा मर्यादा';

  @override
  String get version => 'संस्करण';

  @override
  String get dataWifiOnly => 'केवळ Wi-Fi - सेल्युलर डेटा नाही';

  @override
  String dataPerDay(Object mb) {
    return 'प्रति दिन ${mb}MB';
  }

  @override
  String get dataUnlimited => 'अमर्यादित स्व्ल्युल्र डेटा';

  @override
  String get cellularLimitsInfo =>
      'मोबाइल डेटावर पार्श्वभूमी फोटो डाउनलोड मर्यादित करते.';

  @override
  String get credits =>
      'हवामान डेटा: Open-Meteo.com (CC BY 4.0). इशारे: MeteoAlarm / NWS. नकाशे: © OpenStreetMap, रडार: RainViewer, ढग: EUMETSAT. फोटो: Flickr, Openverse, Wikimedia Commons — हक्क त्यांच्या निर्मात्यांचे आहेत.';

  @override
  String get showPhoto => 'फोटो दाखवा';

  @override
  String get showBackground => 'पार्श्वभूमी दाखवा';

  @override
  String get showHighLow => 'कमाल/किमान तापमान दाखवा';

  @override
  String get location => 'ठिकाण';

  @override
  String get openAppAddPlace => 'ॲप उघडा आणि एखादे ठिकाण जोडा.';

  @override
  String get createWidget => 'विजेट तयार करा';

  @override
  String get noWidgets => 'आपल्या होम स्क्रीनवर हवामानाचे विजेट समाविष्ट करा';

  @override
  String get widgetClock => 'घड्याळासह Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ॲप उघडा';

  @override
  String get condSunny => 'सूर्यप्रकाशित';

  @override
  String get condClear => 'निरभ्र';

  @override
  String get condMostlySunny => 'बहुतांशी सूर्यप्रकाशित';

  @override
  String get condMostlyClear => 'बहुतांशी निरभ्र';

  @override
  String get condPartlyCloudy => 'अंशतः ढगाळ';

  @override
  String get condCloudy => 'ढगाळ';

  @override
  String get condFog => 'धुके';

  @override
  String get condRime => 'गोठवणारे धुके';

  @override
  String get condLightDrizzle => 'हलकी रिमझिम';

  @override
  String get condDrizzle => 'रिमझिम';

  @override
  String get condDenseDrizzle => 'दाट रिमझिम';

  @override
  String get condFreezingDrizzle => 'गोठविणारा पाउस';

  @override
  String get condLightRain => 'हलका पाऊस';

  @override
  String get condRain => 'पाउस';

  @override
  String get condHeavyRain => 'जोरदार पाऊस';

  @override
  String get condFreezingRain => 'अतिशय थंड पाऊस';

  @override
  String get condLightSnow => 'हलकी हिमवृष्टी';

  @override
  String get condSnow => 'बर्फ';

  @override
  String get condHeavySnow => 'जोरदार हिमवृष्टी';

  @override
  String get condSnowGrains => 'हिमकण';

  @override
  String get condLightShowers => 'तुरळक पावसाच्या सरी';

  @override
  String get condShowers => 'पावसाच्या सरी';

  @override
  String get condViolentShowers => 'जोरदार सरी';

  @override
  String get condLightSnowShowers => 'तुरळक हिमवर्षाव';

  @override
  String get condSnowShowers => 'हिमवर्षाव';

  @override
  String get condThunder => 'गडगडाटी वादळे';

  @override
  String get condThunderHail => 'गारांसह वादळ';

  @override
  String get sumSunny => 'सूर्यप्रकाशित';

  @override
  String get sumMostlySunny => 'बहुतांशी सूर्यप्रकाशित';

  @override
  String get sumMostlyClear => 'बहुतांशी निरभ्र';

  @override
  String get sumPartlyCloudy => 'अंशतः ढगाळ';
}
