// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get widgetSettings => 'Valdiklio nuostatos';

  @override
  String get currentLocation => 'Vieta dabar';

  @override
  String get addCity => 'Pridėti miestą';

  @override
  String get editLocations => 'Redaguoti vietas';

  @override
  String get myLocations => 'Mano vietos';

  @override
  String get settings => 'Nuostatos';

  @override
  String get noLocations => 'Nepasirinkta jokių vietų';

  @override
  String get on => 'Įjungta';

  @override
  String get off => 'Išjungta';

  @override
  String deleteLocation(Object name) {
    return 'Ištrinti: $name';
  }

  @override
  String get searchHint => 'Įveskite miestą arba pašto kodą';

  @override
  String get noConnection => 'Nėra ryšio';

  @override
  String get close => 'Uždaryti';

  @override
  String get done => 'DoneDone';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get menu => 'Meniu';

  @override
  String get tools => 'Įrankiai';

  @override
  String get lowAccuracy => 'Žemos vietos tikslumas';

  @override
  String get locationServicesOff => 'Vietos nustatymo paslaugos išjungtos';

  @override
  String get locationRationale =>
      'Norint gauti vietos orų prognozę, programai „Orai“ reikia suteikti prieigą prie įrenginio vietos informacijos';

  @override
  String get enableLocation => 'Įjungti vietos nustatymą';

  @override
  String get allow => 'Suteikti prieigą';

  @override
  String get removeCurrentLocation => 'Pašalinti dabartinę vietą';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatūra dabar: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Aukšta šiandien: $high, Žema šiandien: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Vėjo žvarbumas $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, šaltinis: ';
  }

  @override
  String get poweredByOpenMeteo => 'Orų duomenys: Open-Meteo';

  @override
  String get forecast => 'Prognozė';

  @override
  String get forecastHeading => 'Antraštė „Prognozė“';

  @override
  String get fiveDays => '5 d.';

  @override
  String get tenDays => '10 d.';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Aukšta: $high. Žema: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Aukšta: $high. Maža: $low. Kritulių tikimybė: $pop proc.';
  }

  @override
  String get details => 'Informacija';

  @override
  String get feelsLike => 'Jaučiama temperatūra';

  @override
  String get humidity => 'Drėgnumas';

  @override
  String get visibility => 'Matomumas';

  @override
  String get uvIndex => 'UV indeksas';

  @override
  String get airQuality => 'Oro kokybė';

  @override
  String get uvLow => 'Žemas';

  @override
  String get uvModerate => 'Vidutinis';

  @override
  String get uvHigh => 'Aukštas';

  @override
  String get uvVeryHigh => 'Labai aukštas';

  @override
  String get uvExtreme => 'Ekstremalus';

  @override
  String get aqiGood => 'Gera';

  @override
  String get aqiFair => 'Patenkinama';

  @override
  String get aqiModerate => 'Vidutinė';

  @override
  String get aqiPoor => 'Prasta';

  @override
  String get aqiVeryPoor => 'Labai prasta';

  @override
  String get aqiExtremelyPoor => 'Itin prasta';

  @override
  String todayForecast(Object text) {
    return 'Šiandien – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Šiąnakt – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'aukščiausia temperatūra $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Žemiausia temperatūra $temp';
  }

  @override
  String get summaryWindLight => 'Silpnas, nepastovus vėjas.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir vėjas, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vėjas $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Kritulių tikimybė $pop %.';
  }

  @override
  String get precipitation => 'Krituliai';

  @override
  String get morning => 'Ryte';

  @override
  String get afternoon => 'Popiet';

  @override
  String get evening => 'Vakare';

  @override
  String get night => 'Vėlai vakare';

  @override
  String get precipNext2h => 'Krituliai per artimiausias 2 valandas:';

  @override
  String get windPressure => 'Vėjas ir slėgis';

  @override
  String get wind => 'Vėjas';

  @override
  String get pressure => 'Barometras';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vėjas: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometras: $value $unit.';
  }

  @override
  String get sunMoon => 'Saulė ir mėnulis';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Saulė teka: $rise. Saulė leidžiasi:$set';
  }

  @override
  String get moonPhase0 => 'Jaunatis';

  @override
  String get moonPhase1 => 'Augantis pjautuvas';

  @override
  String get moonPhase2 => 'Priešpilnis';

  @override
  String get moonPhase3 => 'Augantis mėnulis';

  @override
  String get moonPhase4 => 'Pilnatis';

  @override
  String get moonPhase5 => 'Dylantis mėnulis';

  @override
  String get moonPhase6 => 'Delčia';

  @override
  String get moonPhase7 => 'Dylantis pjautuvas';

  @override
  String get map => 'Žemėlapis';

  @override
  String get mapHeading => 'Antraštė „Žemėlapis“';

  @override
  String get radar => 'Radaras';

  @override
  String get satellite => 'Palydovas';

  @override
  String get openFullMap => 'Atidaryti žemėlapį per visą ekraną';

  @override
  String get radarScale => 'Kritulių skalė nuo 1 iki 12 milimetrų per valandą';

  @override
  String alertsTitle(Object place) {
    return 'Įspėjimai – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Šaltinis: $source';
  }

  @override
  String get loadError => 'Nepavyko gauti orų.\nPatikrinkite interneto ryšį.';

  @override
  String get openPhotoPage => 'Atidaryti nuotraukos puslapį';

  @override
  String get openOpenMeteo => 'Atidaryti Open-Meteo svetainę';

  @override
  String get tempUnit => 'Vienetai';

  @override
  String get cellularLimits => 'Duomenų apribojimai mob. ryšio tinkle';

  @override
  String get version => 'Versija';

  @override
  String get dataWifiOnly =>
      'Tik „Wi-Fi“ – duomenų perdavimas mobiliuoju tinklu nenaudojamas';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB per dieną';
  }

  @override
  String get dataUnlimited => 'Neribotas duomenų perdavimas mobiliuoju tinklu';

  @override
  String get cellularLimitsInfo =>
      'Riboja fono nuotraukų atsisiuntimą mobiliuoju ryšiu.';

  @override
  String get credits =>
      'Orų duomenys: Open-Meteo.com (CC BY 4.0). Įspėjimai: MeteoAlarm / NWS. Žemėlapiai: © OpenStreetMap, radaras: RainViewer, debesys: EUMETSAT. Nuotraukos: Flickr, Openverse, Wikimedia Commons — teisės priklauso autoriams.';

  @override
  String get showPhoto => 'Rodyti nuotrauką';

  @override
  String get showBackground => 'Rodyti foną';

  @override
  String get showHighLow => 'Rodyti maks./min. temperatūrą';

  @override
  String get location => 'Vieta';

  @override
  String get openAppAddPlace => 'Atidarykite programą ir pridėkite vietą.';

  @override
  String get createWidget => 'Kurti valdiklį';

  @override
  String get noWidgets => 'Pridėkite orų valdiklį pradžios ekrane';

  @override
  String get widgetClock => 'Pogoda su laikrodžiu';

  @override
  String get widgetEmpty => 'Atidarykite programą Pogoda';

  @override
  String get condSunny => 'Saulėta';

  @override
  String get condClear => 'Giedra';

  @override
  String get condMostlySunny => 'Daugiausiai saulėta';

  @override
  String get condMostlyClear => 'Daugiausiai giedra';

  @override
  String get condPartlyCloudy => 'Mažai debesuota';

  @override
  String get condCloudy => 'Debesuota';

  @override
  String get condFog => 'Rūkas';

  @override
  String get condRime => 'Šąlantis rūkas';

  @override
  String get condLightDrizzle => 'Silpna dulksna';

  @override
  String get condDrizzle => 'Dulksna';

  @override
  String get condDenseDrizzle => 'Tiršta dulksna';

  @override
  String get condFreezingDrizzle => 'Dulksna, lijundra';

  @override
  String get condLightRain => 'Silpnas lietus';

  @override
  String get condRain => 'Lietus';

  @override
  String get condHeavyRain => 'Stiprus lietus';

  @override
  String get condFreezingRain => 'Lietus, lijundra';

  @override
  String get condLightSnow => 'Silpnas sniegas';

  @override
  String get condSnow => 'Snygis';

  @override
  String get condHeavySnow => 'Stiprus snygis';

  @override
  String get condSnowGrains => 'Sniego kruopos';

  @override
  String get condLightShowers => 'Daug kur lietūs';

  @override
  String get condShowers => 'Trumpi lietūs';

  @override
  String get condViolentShowers => 'Smarkūs liūtys';

  @override
  String get condLightSnowShowers => 'Daug kur trumpi snygiai';

  @override
  String get condSnowShowers => 'Trumpi snygiai';

  @override
  String get condThunder => 'Perkūnija';

  @override
  String get condThunderHail => 'Perkūnija su kruša';

  @override
  String get sumSunny => 'Saulėta';

  @override
  String get sumMostlySunny => 'Daugiausiai saulėta';

  @override
  String get sumMostlyClear => 'Daugiausiai giedra';

  @override
  String get sumPartlyCloudy => 'Mažai debesuota';
}
