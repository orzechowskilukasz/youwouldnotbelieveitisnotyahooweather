// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get widgetSettings => 'விட்ஜெட் அமைப்புகள்';

  @override
  String get currentLocation => 'தற்போதைய இடம்';

  @override
  String get addCity => 'நகரத்தைச் சேர்';

  @override
  String get editLocations => 'இடங்களைத் திருத்து';

  @override
  String get myLocations => 'எனது இடங்கள்';

  @override
  String get settings => 'அமைப்புகள்';

  @override
  String get noLocations => 'இடங்கள் தேர்ந்தெடுக்கப்படவில்லை';

  @override
  String get on => 'ஆன்';

  @override
  String get off => 'ஆஃப்';

  @override
  String deleteLocation(Object name) {
    return 'நீக்கு: $name';
  }

  @override
  String get searchHint => 'நகரம் அல்லது அஞ்சல் குறியீட்டை உள்ளிடவும்';

  @override
  String get noConnection => 'இணைப்பு இல்லை';

  @override
  String get close => 'மூடு';

  @override
  String get done => 'முடிந்தது';

  @override
  String get retry => 'மீண்டும் முயற்சிசெய்';

  @override
  String get menu => 'மெனு';

  @override
  String get tools => 'கருவிகள்';

  @override
  String get lowAccuracy => 'குறைந்த இருப்பிடத் துல்லியம்';

  @override
  String get locationServicesOff => 'இடச் சேவைகள் முடக்கப்பட்டுள்ளன';

  @override
  String get locationRationale =>
      'உங்களுக்கு உள்ளூர் வானிலையை வழங்குவதற்காக, உங்கள் சாதனத்தின் இடத்தை வானிலை அணுக வேண்டும்';

  @override
  String get enableLocation => 'இடத்தை இயக்கு';

  @override
  String get allow => 'அணுகலை அனுமதி';

  @override
  String get removeCurrentLocation => 'தற்போதைய இடத்தை அகற்று';

  @override
  String temperatureLabel(Object temp) {
    return 'நடப்பு வெப்பநிலை: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'இன்றைய அதிகம்: $high, இன்றைய குறைவு: $low';
  }

  @override
  String windChill(Object temp) {
    return 'காற்று குளிர்நிலை $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, மூலம்: ';
  }

  @override
  String get poweredByOpenMeteo => 'வானிலைத் தரவு: Open-Meteo';

  @override
  String get forecast => 'முன்னறிவிப்பு';

  @override
  String get forecastHeading => 'முன்னறிவிப்புத் தலைப்பு';

  @override
  String get fiveDays => '5நா';

  @override
  String get tenDays => '10நா';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. அதிகம்: $high. குறைவு: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. அதிகம்: $high. குறைவு: $low. மழை பெய்யக்கூடும்: $pop சதவீதம்';
  }

  @override
  String get details => 'விவரங்கள்';

  @override
  String get feelsLike => 'வெப்ப உணர்வு';

  @override
  String get humidity => 'ஈரப்பதம்';

  @override
  String get visibility => 'தெரிநிலை';

  @override
  String get uvIndex => 'UV குறியீடு';

  @override
  String get airQuality => 'காற்றின் தரம்';

  @override
  String get uvLow => 'குறைவு';

  @override
  String get uvModerate => 'மிதமானது';

  @override
  String get uvHigh => 'அதிகம்';

  @override
  String get uvVeryHigh => 'மிகவும் அதிகம்';

  @override
  String get uvExtreme => 'தீவிரம்';

  @override
  String get aqiGood => 'நன்று';

  @override
  String get aqiFair => 'பரவாயில்லை';

  @override
  String get aqiModerate => 'மிதமானது';

  @override
  String get aqiPoor => 'மோசம்';

  @override
  String get aqiVeryPoor => 'மிக மோசம்';

  @override
  String get aqiExtremelyPoor => 'மிகமிக மோசம்';

  @override
  String todayForecast(Object text) {
    return 'இன்று - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'இன்றிரவு - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'அதிகபட்சம் $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'குறைந்தபட்சம் $temp';
  }

  @override
  String get summaryWindLight => 'லேசான, மாறுபடும் காற்று.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir திசையிலிருந்து காற்று, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'காற்று $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'மழைக்கான வாய்ப்பு $pop%.';
  }

  @override
  String get precipitation => 'மழைப்பொழிவு';

  @override
  String get morning => 'காலை';

  @override
  String get afternoon => 'மதியம்';

  @override
  String get evening => 'மாலை';

  @override
  String get night => 'இரவு';

  @override
  String get precipNext2h => 'அடுத்த 2 மணிநேரத்தில் மழைப்பொழிவு:';

  @override
  String get windPressure => 'காற்று மற்றும் அழுத்தம்';

  @override
  String get wind => 'காற்று';

  @override
  String get pressure => 'பாரோமீட்டர்';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'காற்று: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'பாரோமீட்டர்: $value $unit.';
  }

  @override
  String get sunMoon => 'சூரியன் மற்றும் நிலவு';

  @override
  String sunLabel(Object rise, Object set) {
    return 'சூரியோதயம்: $rise. சூரிய அஸ்தமனம்: $set';
  }

  @override
  String get moonPhase0 => 'அமாவாசை';

  @override
  String get moonPhase1 => 'வளர்பிறைப் பிறை';

  @override
  String get moonPhase2 => 'முதல் கால்';

  @override
  String get moonPhase3 => 'வளர்பிறை';

  @override
  String get moonPhase4 => 'பௌர்ணமி';

  @override
  String get moonPhase5 => 'தேய்பிறை';

  @override
  String get moonPhase6 => 'கடைசி கால்';

  @override
  String get moonPhase7 => 'தேய்பிறைப் பிறை';

  @override
  String get map => 'வரைபடம்';

  @override
  String get mapHeading => 'வரைபடத் தலைப்பு';

  @override
  String get radar => 'ரேடார்';

  @override
  String get satellite => 'செயற்கைக்கோள்';

  @override
  String get openFullMap => 'வரைபடத்தை முழுத் திரையில் திற';

  @override
  String get radarScale =>
      'மணிக்கு 1 முதல் 12 மில்லிமீட்டர் வரையிலான மழை அளவுகோல்';

  @override
  String alertsTitle(Object place) {
    return 'எச்சரிக்கைகள் – $place';
  }

  @override
  String alertSource(Object source) {
    return 'மூலம்: $source';
  }

  @override
  String get loadError =>
      'வானிலையைப் பெற முடியவில்லை.\nஉங்கள் இணைய இணைப்பைச் சரிபார்க்கவும்.';

  @override
  String get openPhotoPage => 'புகைப்படப் பக்கத்தைத் திற';

  @override
  String get openOpenMeteo => 'Open-Meteo இணையதளத்தைத் திற';

  @override
  String get tempUnit => 'அலகுகள்';

  @override
  String get cellularLimits => 'செல்லுலார் தரவு வரம்புகள்';

  @override
  String get version => 'பதிப்பு';

  @override
  String get dataWifiOnly => 'Wi-Fi மட்டும் - செல்லுலார் தரவு இல்லை';

  @override
  String dataPerDay(Object mb) {
    return 'ஒரு நாளைக்கு ${mb}MB';
  }

  @override
  String get dataUnlimited => 'வரம்பற்ற செல்லுலார் தரவு';

  @override
  String get cellularLimitsInfo =>
      'மொபைல் டேட்டாவில் பின்னணிப் படங்களைப் பதிவிறக்குவதைக் கட்டுப்படுத்துகிறது.';

  @override
  String get credits =>
      'வானிலைத் தரவு: Open-Meteo.com (CC BY 4.0). எச்சரிக்கைகள்: MeteoAlarm / NWS. வரைபடங்கள்: © OpenStreetMap, ரேடார்: RainViewer, மேகங்கள்: EUMETSAT. புகைப்படங்கள்: Flickr, Openverse, Wikimedia Commons — உரிமைகள் படைப்பாளர்களுக்கு உரியவை.';

  @override
  String get showPhoto => 'புகைப்படத்தைக் காட்டு';

  @override
  String get showBackground => 'பின்னணியைக் காட்டு';

  @override
  String get showHighLow => 'அதிகபட்ச/குறைந்தபட்ச வெப்பநிலையைக் காட்டு';

  @override
  String get location => 'இடம்';

  @override
  String get openAppAddPlace =>
      'பயன்பாட்டைத் திறந்து ஓர் இடத்தைச் சேர்க்கவும்.';

  @override
  String get createWidget => 'விட்ஜெட்டை உருவாக்கு';

  @override
  String get noWidgets =>
      'உங்கள் முகப்புத் திரையில் வானிலை விட்ஜெட்டைச் சேர்க்கவும்';

  @override
  String get widgetClock => 'கடிகாரத்துடன் Pogoda';

  @override
  String get widgetEmpty => 'Pogoda பயன்பாட்டைத் திறக்கவும்';

  @override
  String get condSunny => 'தெளிவான வானிலை';

  @override
  String get condClear => 'தெளிவு';

  @override
  String get condMostlySunny => 'மிகத்தெளிவான வானிலை';

  @override
  String get condMostlyClear => 'பெரும்பாலும் தெளிவு';

  @override
  String get condPartlyCloudy => 'ஓரளவு மேகமூட்டம்';

  @override
  String get condCloudy => 'மேகமூட்டம்';

  @override
  String get condFog => 'மூடுபனி';

  @override
  String get condRime => 'உறைபனி மூடுபனி';

  @override
  String get condLightDrizzle => 'லேசான தூறல்';

  @override
  String get condDrizzle => 'மழைத்தூறல்';

  @override
  String get condDenseDrizzle => 'அடர்த்தியான தூறல்';

  @override
  String get condFreezingDrizzle => 'உறை தூறல்';

  @override
  String get condLightRain => 'லேசான மழை';

  @override
  String get condRain => 'மழை';

  @override
  String get condHeavyRain => 'கன மழை';

  @override
  String get condFreezingRain => 'உறைபனி மழை';

  @override
  String get condLightSnow => 'லேசான பனிப்பொழிவு';

  @override
  String get condSnow => 'பனி';

  @override
  String get condHeavySnow => 'கடும் பனி';

  @override
  String get condSnowGrains => 'பனித் துகள்கள்';

  @override
  String get condLightShowers => 'ஆங்காங்கே மழை';

  @override
  String get condShowers => 'மழைத்தூறல்கள்';

  @override
  String get condViolentShowers => 'கனமழை';

  @override
  String get condLightSnowShowers => 'ஆங்காங்கே பனிப்பொழிவு';

  @override
  String get condSnowShowers => 'பனிச் சாரல்கள்';

  @override
  String get condThunder => 'இடியுடன் கூடிய மழை';

  @override
  String get condThunderHail => 'ஆலங்கட்டியுடன் இடியுடன் கூடிய மழை';

  @override
  String get sumSunny => 'தெளிவான வானிலை';

  @override
  String get sumMostlySunny => 'மிகத்தெளிவான வானிலை';

  @override
  String get sumMostlyClear => 'பெரும்பாலும் தெளிவு';

  @override
  String get sumPartlyCloudy => 'ஓரளவு மேகமூட்டம்';
}
