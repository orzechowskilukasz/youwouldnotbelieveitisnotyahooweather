// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get widgetSettings => 'विजेट सेटिंग';

  @override
  String get currentLocation => 'वर्तमान स्थान';

  @override
  String get addCity => 'शहर जोड़ें';

  @override
  String get editLocations => 'स्थान संपादित करें';

  @override
  String get myLocations => 'मेरे स्थान';

  @override
  String get settings => 'सेटिंग';

  @override
  String get noLocations => 'कोई स्थान चयनित नहीं है';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String deleteLocation(Object name) {
    return 'हटाएँ: $name';
  }

  @override
  String get searchHint => 'शहर या ज़िप कोड दर्ज करें';

  @override
  String get noConnection => 'कनेक्‍शन नहीं';

  @override
  String get close => 'बंद करें';

  @override
  String get done => 'पूर्ण';

  @override
  String get retry => 'दोबारा कोशिश करें';

  @override
  String get menu => 'मेनू';

  @override
  String get tools => 'टूल';

  @override
  String get lowAccuracy => 'स्थान सटीकता कम';

  @override
  String get locationServicesOff => 'स्थान सेवाएँ अक्षम हैं';

  @override
  String get locationRationale =>
      'स्थानीय पूर्वानुमान प्रदान करने के लिए मौसम को आपके डिवाइस के स्थान की एक्सेस आवश्यक है';

  @override
  String get enableLocation => 'स्थान चालू करें';

  @override
  String get allow => 'एक्सेस की अनुमति दें';

  @override
  String get removeCurrentLocation => 'वर्तमान स्थान निकालें';

  @override
  String temperatureLabel(Object temp) {
    return 'वर्तमान तापमान: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'आज का उच्च: $high, आज का निम्न: $low';
  }

  @override
  String windChill(Object temp) {
    return 'सर्द हवा $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, स्रोत: ';
  }

  @override
  String get poweredByOpenMeteo => 'मौसम डेटा: Open-Meteo';

  @override
  String get forecast => 'पूर्वानुमान';

  @override
  String get forecastHeading => 'पूर्वानुमान शीर्षक';

  @override
  String get fiveDays => '5दि';

  @override
  String get tenDays => '10दि';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day। $condition. उच्च: $high. निम्न: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day। $condition. उच्च: $high. निम्न: $low. वर्षण की संभावना: $pop प्रतिशत';
  }

  @override
  String get details => 'विवरण';

  @override
  String get feelsLike => 'वास्तविक अनुभूति';

  @override
  String get humidity => 'आर्द्रता';

  @override
  String get visibility => 'दृश्यता';

  @override
  String get uvIndex => 'UV इंडेक्स';

  @override
  String get airQuality => 'हवा की गुणवत्ता';

  @override
  String get uvLow => 'निम्न';

  @override
  String get uvModerate => 'मध्यम';

  @override
  String get uvHigh => 'उच्च';

  @override
  String get uvVeryHigh => 'अति उच्च';

  @override
  String get uvExtreme => 'गंभीर';

  @override
  String get aqiGood => 'अच्छी';

  @override
  String get aqiFair => 'ठीक';

  @override
  String get aqiModerate => 'मध्यम';

  @override
  String get aqiPoor => 'खराब';

  @override
  String get aqiVeryPoor => 'बहुत खराब';

  @override
  String get aqiExtremelyPoor => 'अत्यंत खराब';

  @override
  String todayForecast(Object text) {
    return 'आज - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'आज रात - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'अधिकतम $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'न्यूनतम $temp';
  }

  @override
  String get summaryWindLight => 'हल्की, परिवर्तनशील हवा।';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir दिशा से हवा, $low–$high $unit।';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'हवा $low–$high $unit।';
  }

  @override
  String summaryPop(Object pop) {
    return 'वर्षा की संभावना $pop%।';
  }

  @override
  String get precipitation => 'वर्षण';

  @override
  String get morning => 'सुबह';

  @override
  String get afternoon => 'दोपहर';

  @override
  String get evening => 'शाम';

  @override
  String get night => 'रात्रि';

  @override
  String get precipNext2h => 'अगले 2 घंटों में वर्षा:';

  @override
  String get windPressure => 'हवा और दबाव';

  @override
  String get wind => 'हवा';

  @override
  String get pressure => 'बैरोमीटर';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'हवा: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'बैरोमीटर: $value $unit.';
  }

  @override
  String get sunMoon => 'सूर्य और चंद्रमा';

  @override
  String sunLabel(Object rise, Object set) {
    return 'सूर्योदय: $rise. सूर्यास्त: $set';
  }

  @override
  String get moonPhase0 => 'अमावस्या';

  @override
  String get moonPhase1 => 'बढ़ता अर्धचंद्र';

  @override
  String get moonPhase2 => 'प्रथम चतुर्थांश';

  @override
  String get moonPhase3 => 'बढ़ता चंद्रमा';

  @override
  String get moonPhase4 => 'पूर्णिमा';

  @override
  String get moonPhase5 => 'घटता चंद्रमा';

  @override
  String get moonPhase6 => 'अंतिम चतुर्थांश';

  @override
  String get moonPhase7 => 'घटता अर्धचंद्र';

  @override
  String get map => 'मानचित्र';

  @override
  String get mapHeading => 'मानचित्र शीर्षक';

  @override
  String get radar => 'रडार';

  @override
  String get satellite => 'उपग्रह';

  @override
  String get openFullMap => 'मानचित्र को पूर्ण स्क्रीन में खोलें';

  @override
  String get radarScale => 'प्रति घंटे 1 से 12 मिलीमीटर वर्षा का पैमाना';

  @override
  String alertsTitle(Object place) {
    return 'चेतावनियाँ – $place';
  }

  @override
  String alertSource(Object source) {
    return 'स्रोत: $source';
  }

  @override
  String get loadError =>
      'मौसम प्राप्त नहीं किया जा सका।\nअपना इंटरनेट कनेक्शन जांचें।';

  @override
  String get openPhotoPage => 'फ़ोटो का पेज खोलें';

  @override
  String get openOpenMeteo => 'Open-Meteo वेबसाइट खोलें';

  @override
  String get tempUnit => 'इकाइयाँ';

  @override
  String get cellularLimits => 'सेल्यूलर डेटा सीमा';

  @override
  String get version => 'संस्करण';

  @override
  String get dataWifiOnly => 'केवल Wi-Fi - कोई सेल्यूलर डेटा नहीं';

  @override
  String dataPerDay(Object mb) {
    return 'प्रतिदिन ${mb}MB';
  }

  @override
  String get dataUnlimited => 'असीमित सेल्यूलर डेटा';

  @override
  String get cellularLimitsInfo =>
      'मोबाइल डेटा पर बैकग्राउंड फ़ोटो डाउनलोड सीमित करता है।';

  @override
  String get credits =>
      'मौसम डेटा: Open-Meteo.com (CC BY 4.0). चेतावनियाँ: MeteoAlarm / NWS. मानचित्र: © OpenStreetMap, रडार: RainViewer, बादल: EUMETSAT. फ़ोटो: Flickr, Openverse, Wikimedia Commons — अधिकार उनके लेखकों के हैं।';

  @override
  String get showPhoto => 'फ़ोटो दिखाएं';

  @override
  String get showBackground => 'पृष्ठभूमि दिखाएँ';

  @override
  String get showHighLow => 'अधिक/न्यून तापमान दिखाएँ';

  @override
  String get location => 'स्थान';

  @override
  String get openAppAddPlace => 'ऐप खोलें और कोई स्थान जोड़ें।';

  @override
  String get createWidget => 'विजेट बनाएँ';

  @override
  String get noWidgets => 'अपनी होम स्क्रीन पर कोई मौसम विजेट जोड़ें';

  @override
  String get widgetClock => 'घड़ी के साथ Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ऐप खोलें';

  @override
  String get condSunny => 'धूप';

  @override
  String get condClear => 'साफ़';

  @override
  String get condMostlySunny => 'अधिकांश समय खिली धूप';

  @override
  String get condMostlyClear => 'अधिकांश समय साफ़';

  @override
  String get condPartlyCloudy => 'आंशिक रूप से बादल';

  @override
  String get condCloudy => 'बादलों से घिरा हुआ';

  @override
  String get condFog => 'धुंध';

  @override
  String get condRime => 'जमा देने वाला कोहरा';

  @override
  String get condLightDrizzle => 'हल्की बूंदाबांदी';

  @override
  String get condDrizzle => 'बूँदाबाँदी';

  @override
  String get condDenseDrizzle => 'घनी बूंदाबांदी';

  @override
  String get condFreezingDrizzle => 'बर्फ़ीली बूँदाबाँदी';

  @override
  String get condLightRain => 'हल्की बारिश';

  @override
  String get condRain => 'वर्षा';

  @override
  String get condHeavyRain => 'भारी बारिश';

  @override
  String get condFreezingRain => 'बर्फ़ीली बारिश';

  @override
  String get condLightSnow => 'हल्की बर्फबारी';

  @override
  String get condSnow => 'बर्फ़';

  @override
  String get condHeavySnow => 'भारी बर्फ़बारी';

  @override
  String get condSnowGrains => 'बर्फ के कण';

  @override
  String get condLightShowers => 'छिटपुट बूँदाबाँदी';

  @override
  String get condShowers => 'बारिश';

  @override
  String get condViolentShowers => 'तेज़ बौछारें';

  @override
  String get condLightSnowShowers => 'छिटपुट बर्फ़बारी';

  @override
  String get condSnowShowers => 'हिम वर्षा';

  @override
  String get condThunder => 'तूफ़ान';

  @override
  String get condThunderHail => 'ओलों के साथ आंधी-तूफान';

  @override
  String get sumSunny => 'धूप';

  @override
  String get sumMostlySunny => 'अधिकांश समय खिली धूप';

  @override
  String get sumMostlyClear => 'अधिकांश समय साफ़';

  @override
  String get sumPartlyCloudy => 'आंशिक रूप से बादल';
}
