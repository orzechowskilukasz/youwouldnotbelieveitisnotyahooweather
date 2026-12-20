// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get widgetSettings => 'വിജിറ്റ് സജ്ജീകരണങ്ങള്‍';

  @override
  String get currentLocation => 'ഇപ്പോഴത്തെ ലൊക്കേഷന്‍';

  @override
  String get addCity => 'നഗരം ചേര്‍ക്കുക';

  @override
  String get editLocations => 'സ്ഥലങ്ങള്‍ എഡിറ്റ്‌ ചെയ്യൂ';

  @override
  String get myLocations => 'എന്‍റെലൊക്കേഷനുകള്‍';

  @override
  String get settings => 'സജ്ജീകരണങ്ങള്‍';

  @override
  String get noLocations => 'ലൊക്കേഷനുകള്‍ തെരഞ്ഞെടുത്തിട്ടില്ല';

  @override
  String get on => 'ഓണ്‍';

  @override
  String get off => 'ഓഫ്';

  @override
  String deleteLocation(Object name) {
    return 'മായ്ചുകളയൂ: $name';
  }

  @override
  String get searchHint => 'നഗരമോ സിപ്പ് കോഡോ എന്‍റര്‍ ചെയ്യൂ';

  @override
  String get noConnection => 'കണക്ഷന്‍ ഇല്ല';

  @override
  String get close => 'അടയ്ക്കൂ';

  @override
  String get done => 'നിര്‍വഹിച്ചു';

  @override
  String get retry => 'വീണ്ടും ശ്രമിക്കുക';

  @override
  String get menu => 'മെനു';

  @override
  String get tools => 'ടൂളുകൾ';

  @override
  String get lowAccuracy => 'ലൊക്കേഷൻ കൃത്യത കുറവാണ്';

  @override
  String get locationServicesOff =>
      'ലൊക്കേഷന്‍ സേവനങ്ങള്‍ ഡിസേബിള്‍ ചെയ്തിരിക്കുന്നു';

  @override
  String get locationRationale =>
      'നിങ്ങളുടെ പ്രാദേശിക കാലാവസ്ഥാ പ്രവചനത്തിന് നിങ്ങളുടെ ഡിവൈസ് ലൊക്കേഷന്‍ വെതറിന് ആക്സെസ് ചെയ്യേണ്ടതുണ്ട്';

  @override
  String get enableLocation => 'ലൊക്കേഷന്‍ ഓണ്‍ ചെയ്യൂ';

  @override
  String get allow => 'ആക്സെസ് അനുവദിക്കൂ';

  @override
  String get removeCurrentLocation => 'ഇപ്പോഴത്തെ സ്ഥലം നീക്കം ചെയ്യൂ';

  @override
  String temperatureLabel(Object temp) {
    return 'ഇപ്പോഴത്തെ ഊഷ്മാവ്: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'ഇന്നത്തെ കൂടിയത്: $high, ഇന്നത്തെ കുറഞ്ഞത്: $low';
  }

  @override
  String windChill(Object temp) {
    return 'കാറ്റിന്‍റെ ശീതം $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, ഉറവിടം: ';
  }

  @override
  String get poweredByOpenMeteo => 'കാലാവസ്ഥാ ഡാറ്റ: Open-Meteo';

  @override
  String get forecast => 'കാലാവസ്ഥാ പ്രവചനം';

  @override
  String get forecastHeading => 'കാലാവസ്ഥാ പ്രവചനം പ്രധാന വാര്‍ത്തകള്‍';

  @override
  String get fiveDays => '5ഡി';

  @override
  String get tenDays => '10ഡി';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. കൂടിയത്: $high. കുറഞ്ഞത്: : $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. കൂടിയത്: $high. കുറഞ്ഞത്: $low. മഴയ്ക്കുള്ള സാധ്യത: $pop ശതമാനം';
  }

  @override
  String get details => 'വിശദാംശങ്ങള്‍';

  @override
  String get feelsLike => 'അനുഭവപ്പെടുന്നത്';

  @override
  String get humidity => 'ഈര്‍പ്പം';

  @override
  String get visibility => 'കണ്ണിനു കാണാവുന്ന ദൂരം';

  @override
  String get uvIndex => 'യുവി സൂചകം';

  @override
  String get airQuality => 'വായുവിന്റെ ഗുണനിലവാരം';

  @override
  String get uvLow => 'താഴ്ന്നത്';

  @override
  String get uvModerate => 'മിതമായത്';

  @override
  String get uvHigh => 'ഉയര്‍ന്നത്';

  @override
  String get uvVeryHigh => 'വളരെ ഉയര്‍ന്നത്';

  @override
  String get uvExtreme => 'കഠിനമായാത്';

  @override
  String get aqiGood => 'നല്ലത്';

  @override
  String get aqiFair => 'തൃപ്തികരം';

  @override
  String get aqiModerate => 'മിതമായത്';

  @override
  String get aqiPoor => 'മോശം';

  @override
  String get aqiVeryPoor => 'വളരെ മോശം';

  @override
  String get aqiExtremelyPoor => 'അതീവ മോശം';

  @override
  String todayForecast(Object text) {
    return 'ഇന്ന്‍ - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'ഇന്നു രാത്രി - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'കൂടിയ താപനില $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'കുറഞ്ഞ താപനില $temp';
  }

  @override
  String get summaryWindLight => 'നേരിയ, മാറിമാറി വീശുന്ന കാറ്റ്.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir ദിശയിൽ നിന്ന് കാറ്റ്, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'കാറ്റ് $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'മഴയ്ക്കുള്ള സാധ്യത $pop%.';
  }

  @override
  String get precipitation => 'മഴയ്ക്കുള്ള സാധ്യത';

  @override
  String get morning => 'രാവിലെ';

  @override
  String get afternoon => 'ഉച്ച കഴിഞ്ഞ്';

  @override
  String get evening => 'വൈകുന്നേരം';

  @override
  String get night => 'രാത്രി';

  @override
  String get precipNext2h => 'അടുത്ത 2 മണിക്കൂറിലെ മഴ:';

  @override
  String get windPressure => 'കാറ്റും മര്‍ദ്ദവും';

  @override
  String get wind => 'കാറ്റ്';

  @override
  String get pressure => 'ബാരോമീറ്റര്‍';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'കാറ്റ്: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'ബാരോമീറ്റര്‍: $value $unit.';
  }

  @override
  String get sunMoon => 'സൂര്യനും ചന്ദ്രനും';

  @override
  String sunLabel(Object rise, Object set) {
    return 'സൂര്യോദയം: $rise. സൂര്യാസ്തമയം: $set';
  }

  @override
  String get moonPhase0 => 'അമാവാസി';

  @override
  String get moonPhase1 => 'വളരുന്ന ചന്ദ്രക്കല';

  @override
  String get moonPhase2 => 'ഒന്നാം പാദം';

  @override
  String get moonPhase3 => 'വളരുന്ന ചന്ദ്രൻ';

  @override
  String get moonPhase4 => 'പൗർണ്ണമി';

  @override
  String get moonPhase5 => 'ക്ഷയിക്കുന്ന ചന്ദ്രൻ';

  @override
  String get moonPhase6 => 'അവസാന പാദം';

  @override
  String get moonPhase7 => 'ക്ഷയിക്കുന്ന ചന്ദ്രക്കല';

  @override
  String get map => 'ഭൂപടം';

  @override
  String get mapHeading => 'മാപ്പ് ഹെഡിങ്';

  @override
  String get radar => 'റഡാര്‍';

  @override
  String get satellite => 'സാറ്റലൈറ്റ്';

  @override
  String get openFullMap => 'മാപ്പ് പൂർണ്ണ സ്ക്രീനിൽ തുറക്കുക';

  @override
  String get radarScale =>
      'മണിക്കൂറിൽ 1 മുതൽ 12 മില്ലിമീറ്റർ വരെ മഴയുടെ സ്കെയിൽ';

  @override
  String alertsTitle(Object place) {
    return 'മുന്നറിയിപ്പുകള്‍ – $place';
  }

  @override
  String alertSource(Object source) {
    return 'ഉറവിടം: $source';
  }

  @override
  String get loadError =>
      'കാലാവസ്ഥ ലഭ്യമാക്കാനാകുന്നില്ല.\nനിങ്ങളുടെ ഇന്റർനെറ്റ് കണക്ഷൻ പരിശോധിക്കുക.';

  @override
  String get openPhotoPage => 'ഫോട്ടോയുടെ പേജ് തുറക്കുക';

  @override
  String get openOpenMeteo => 'Open-Meteo വെബ്സൈറ്റ് തുറക്കുക';

  @override
  String get tempUnit => 'യൂണിറ്റുകള്‍';

  @override
  String get cellularLimits => 'സെല്ലുലാര്‍ ഡാറ്റാ പരിധികള്‍';

  @override
  String get version => 'പതിപ്പ്';

  @override
  String get dataWifiOnly => 'വൈ-ഫൈ മാത്രം-സെല്ലുലാര്‍ ഡാറ്റ ഇല്ല';

  @override
  String dataPerDay(Object mb) {
    return '$mb എംബി പ്രതിദിനം';
  }

  @override
  String get dataUnlimited => 'പരിധികള്‍ ഇല്ലാത്ത സെല്ലുലാര്‍ ഡാറ്റ';

  @override
  String get cellularLimitsInfo =>
      'മൊബൈൽ ഡാറ്റയിൽ പശ്ചാത്തല ഫോട്ടോകളുടെ ഡൗൺലോഡ് പരിമിതപ്പെടുത്തുന്നു.';

  @override
  String get credits =>
      'കാലാവസ്ഥാ ഡാറ്റ: Open-Meteo.com (CC BY 4.0). മുന്നറിയിപ്പുകൾ: MeteoAlarm / NWS. മാപ്പുകൾ: © OpenStreetMap, റഡാർ: RainViewer, മേഘങ്ങൾ: EUMETSAT. ഫോട്ടോകൾ: Flickr, Openverse, Wikimedia Commons — അവകാശങ്ങൾ രചയിതാക്കൾക്ക്.';

  @override
  String get showPhoto => 'ഫോട്ടോ കാണിക്കുക';

  @override
  String get showBackground => 'പശ്ചാത്തലം കാട്ടൂ';

  @override
  String get showHighLow => 'കൂടിയ/കുറഞ്ഞ താപനില കാട്ടൂ';

  @override
  String get location => 'ലൊക്കേഷന്‍';

  @override
  String get openAppAddPlace => 'ആപ്പ് തുറന്ന് ഒരു സ്ഥലം ചേർക്കുക.';

  @override
  String get createWidget => 'വിജിറ്റ് സൃഷ്ടിക്കൂ';

  @override
  String get noWidgets =>
      'നിങ്ങളുടെ ഹോം സ്ക്രീനില്‍ ഒരു വെതര്‍ വിജിറ്റ് ചേര്‍ക്കൂ';

  @override
  String get widgetClock => 'ക്ലോക്കോടുകൂടിയ Pogoda';

  @override
  String get widgetEmpty => 'Pogoda ആപ്പ് തുറക്കുക';

  @override
  String get condSunny => 'പ്രസന്നം';

  @override
  String get condClear => 'തെളിഞ്ഞ';

  @override
  String get condMostlySunny => 'ഏറെയും പ്രസന്നം';

  @override
  String get condMostlyClear => 'ഏറെയും തെളിഞ്ഞ';

  @override
  String get condPartlyCloudy => 'ഭാഗികമായി മേഘാവൃതം';

  @override
  String get condCloudy => 'മേഘാവൃതം';

  @override
  String get condFog => 'മൂടല്‍മഞ്ഞ്';

  @override
  String get condRime => 'തണുത്തുറയുന്ന മൂടൽമഞ്ഞ്';

  @override
  String get condLightDrizzle => 'നേരിയ ചാറ്റൽമഴ';

  @override
  String get condDrizzle => 'ചാറ്റല്‍ മഴ';

  @override
  String get condDenseDrizzle => 'കനത്ത ചാറ്റൽമഴ';

  @override
  String get condFreezingDrizzle => 'മരംകോച്ചുന്ന ചാറ്റല്‍ മഴ';

  @override
  String get condLightRain => 'നേരിയ മഴ';

  @override
  String get condRain => 'മഴ';

  @override
  String get condHeavyRain => 'കനത്ത മഴ';

  @override
  String get condFreezingRain => 'മരംകോച്ചുന്ന മഴ';

  @override
  String get condLightSnow => 'നേരിയ മഞ്ഞുവീഴ്ച';

  @override
  String get condSnow => 'മഞ്ഞ്';

  @override
  String get condHeavySnow => 'കനത്ത മഞ്ഞ്';

  @override
  String get condSnowGrains => 'മഞ്ഞുതരികൾ';

  @override
  String get condLightShowers => 'അങ്ങിങ്ങ് മഴ';

  @override
  String get condShowers => 'ചാറ്റല്‍';

  @override
  String get condViolentShowers => 'ശക്തമായ മഴ';

  @override
  String get condLightSnowShowers => 'അങ്ങിങ്ങ് മഞ്ഞു മഴ';

  @override
  String get condSnowShowers => 'മഞ്ഞു മഴ';

  @override
  String get condThunder => 'ഇടിമിന്നലോടു കൂടിയ കൊടുങ്കാറ്റ്';

  @override
  String get condThunderHail => 'ആലിപ്പഴത്തോടുകൂടിയ ഇടിമിന്നൽ';

  @override
  String get sumSunny => 'പ്രസന്നം';

  @override
  String get sumMostlySunny => 'ഏറെയും പ്രസന്നം';

  @override
  String get sumMostlyClear => 'ഏറെയും തെളിഞ്ഞ';

  @override
  String get sumPartlyCloudy => 'ഭാഗികമായി മേഘാവൃതം';
}
