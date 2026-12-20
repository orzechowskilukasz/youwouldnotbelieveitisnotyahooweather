// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Latvian (`lv`).
class AppLocalizationsLv extends AppLocalizations {
  AppLocalizationsLv([String locale = 'lv']) : super(locale);

  @override
  String get widgetSettings => 'Logrīka iestatījumi';

  @override
  String get currentLocation => 'Pašreizējā atrašanās vieta';

  @override
  String get addCity => 'Pievienot pilsētu';

  @override
  String get editLocations => 'Rediģēt atrašanās vietas';

  @override
  String get myLocations => 'Manas atrašanās vietas';

  @override
  String get settings => 'Iestatījumi';

  @override
  String get noLocations => 'Nav atlasīta neviena atrašanās vieta';

  @override
  String get on => 'Ieslēgt';

  @override
  String get off => 'Izslēgt';

  @override
  String deleteLocation(Object name) {
    return 'Dzēst: $name';
  }

  @override
  String get searchHint => 'Ievadiet pilsētu vai pasta indeksu';

  @override
  String get noConnection => 'Nav savienojuma';

  @override
  String get close => 'Aizvērt';

  @override
  String get done => 'Gatavs';

  @override
  String get retry => 'Mēģināt vēlreiz';

  @override
  String get menu => 'Izvēlne';

  @override
  String get tools => 'Rīki';

  @override
  String get lowAccuracy => 'Zema atrašanās vietas precizitāte';

  @override
  String get locationServicesOff =>
      'Atrašanās vietas noteikšanas pakalpojumi ir atspējoti';

  @override
  String get locationRationale =>
      'Pakalpojumam Laika ziņas ir nepieciešama piekļuve jūsu ierīces atrašanās vietai, lai nodrošinātu vietējo laika prognozi';

  @override
  String get enableLocation => 'Ieslēgt atrašanās vietas pakalpojumu';

  @override
  String get allow => 'Atļaut piekļuvi';

  @override
  String get removeCurrentLocation => 'Noņemt pašreizējo atrašanās vietu';

  @override
  String temperatureLabel(Object temp) {
    return 'Pašreizējā temperatūra: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Šodienas augstākā temperatūra: $high, Šodienas zemākā temperatūra: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Vēja dzesējošais efekts $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, avots: ';
  }

  @override
  String get poweredByOpenMeteo => 'Laikapstākļu dati: Open-Meteo';

  @override
  String get forecast => 'Prognoze';

  @override
  String get forecastHeading => 'Prognozes virsraksts';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Augstākā: $high. Zemākā: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Augstākā: $high. Zemākā: $low. Nokrišņu iespējamība: $pop procenti';
  }

  @override
  String get details => 'Detalizēta informācija';

  @override
  String get feelsLike => 'Šķiet, ka ir';

  @override
  String get humidity => 'Mitrums';

  @override
  String get visibility => 'Redzamība';

  @override
  String get uvIndex => 'UV indekss';

  @override
  String get airQuality => 'Gaisa kvalitāte';

  @override
  String get uvLow => 'Zems';

  @override
  String get uvModerate => 'Vidēji spēcīgs';

  @override
  String get uvHigh => 'Spēcīgs';

  @override
  String get uvVeryHigh => 'Ļoti augsts';

  @override
  String get uvExtreme => 'Ārkārtīgi spēcīgs';

  @override
  String get aqiGood => 'Laba';

  @override
  String get aqiFair => 'Apmierinoša';

  @override
  String get aqiModerate => 'Mērena';

  @override
  String get aqiPoor => 'Slikta';

  @override
  String get aqiVeryPoor => 'Ļoti slikta';

  @override
  String get aqiExtremelyPoor => 'Ārkārtīgi slikta';

  @override
  String todayForecast(Object text) {
    return 'Šodien – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Šonakt – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'augstākā temperatūra $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Zemākā temperatūra $temp';
  }

  @override
  String get summaryWindLight => 'Vājš, mainīga virziena vējš.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vējš no $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vējš $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Nokrišņu iespējamība $pop%.';
  }

  @override
  String get precipitation => 'Nokrišņi';

  @override
  String get morning => 'Rīts';

  @override
  String get afternoon => 'Pēcpusdiena';

  @override
  String get evening => 'Vakars';

  @override
  String get night => 'Nakts';

  @override
  String get precipNext2h => 'Nokrišņi nākamajās 2 stundās:';

  @override
  String get windPressure => 'Vējš un spiediens';

  @override
  String get wind => 'Vējš';

  @override
  String get pressure => 'Barometrs';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vējš: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometrs: $value $unit.';
  }

  @override
  String get sunMoon => 'Saule un mēness';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Saullēkts: $rise. Saulriets: $set';
  }

  @override
  String get moonPhase0 => 'Jauns mēness';

  @override
  String get moonPhase1 => 'Augošs sirpis';

  @override
  String get moonPhase2 => 'Pirmais ceturksnis';

  @override
  String get moonPhase3 => 'Augošs mēness';

  @override
  String get moonPhase4 => 'Pilnmēness';

  @override
  String get moonPhase5 => 'Dilstošs mēness';

  @override
  String get moonPhase6 => 'Pēdējais ceturksnis';

  @override
  String get moonPhase7 => 'Dilstošs sirpis';

  @override
  String get map => 'Karte';

  @override
  String get mapHeading => 'Kartes virsraksts';

  @override
  String get radar => 'Radars';

  @override
  String get satellite => 'Satelīts';

  @override
  String get openFullMap => 'Atvērt karti pilnekrāna režīmā';

  @override
  String get radarScale => 'Nokrišņu skala no 1 līdz 12 milimetriem stundā';

  @override
  String alertsTitle(Object place) {
    return 'Brīdinājumi – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Avots: $source';
  }

  @override
  String get loadError =>
      'Nevar iegūt laikapstākļus.\nPārbaudiet interneta savienojumu.';

  @override
  String get openPhotoPage => 'Atvērt fotoattēla lapu';

  @override
  String get openOpenMeteo => 'Atvērt Open-Meteo vietni';

  @override
  String get tempUnit => 'Vienības';

  @override
  String get cellularLimits => 'Mobilo datu ierobežojumi';

  @override
  String get version => 'Versija';

  @override
  String get dataWifiOnly => 'Tikai Wi-Fi – neizmantot mobilos datus';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB dienā';
  }

  @override
  String get dataUnlimited => 'Neierobežoti mobilie dati';

  @override
  String get cellularLimitsInfo =>
      'Ierobežo fona fotoattēlu lejupielādi, izmantojot mobilos datus.';

  @override
  String get credits =>
      'Laikapstākļu dati: Open-Meteo.com (CC BY 4.0). Brīdinājumi: MeteoAlarm / NWS. Kartes: © OpenStreetMap, radars: RainViewer, mākoņi: EUMETSAT. Fotoattēli: Flickr, Openverse, Wikimedia Commons — tiesības pieder autoriem.';

  @override
  String get showPhoto => 'Rādīt fotoattēlu';

  @override
  String get showBackground => 'Rādīt fonu';

  @override
  String get showHighLow => 'Parādīt maks./min. temperatūru';

  @override
  String get location => 'Atrašanās vieta';

  @override
  String get openAppAddPlace => 'Atveriet lietotni un pievienojiet vietu.';

  @override
  String get createWidget => 'Izveidot logrīku';

  @override
  String get noWidgets => 'Pievienojiet sākuma ekrānam laika ziņu logrīku';

  @override
  String get widgetClock => 'Pogoda ar pulksteni';

  @override
  String get widgetEmpty => 'Atveriet lietotni Pogoda';

  @override
  String get condSunny => 'Saulains';

  @override
  String get condClear => 'Skaidrs';

  @override
  String get condMostlySunny => 'Pārsvarā saulains';

  @override
  String get condMostlyClear => 'Pārsvarā skaidrs';

  @override
  String get condPartlyCloudy => 'Daļēji mākoņains';

  @override
  String get condCloudy => 'Mākoņains';

  @override
  String get condFog => 'Migla';

  @override
  String get condRime => 'Sasalstoša migla';

  @override
  String get condLightDrizzle => 'Vājš smidzinājums';

  @override
  String get condDrizzle => 'Smalks lietus';

  @override
  String get condDenseDrizzle => 'Biezs smidzinājums';

  @override
  String get condFreezingDrizzle => 'Sasalstošs smalks lietus';

  @override
  String get condLightRain => 'Vājš lietus';

  @override
  String get condRain => 'Lietus';

  @override
  String get condHeavyRain => 'Stiprs lietus';

  @override
  String get condFreezingRain => 'Sasalstošs lietus';

  @override
  String get condLightSnow => 'Vājš sniegs';

  @override
  String get condSnow => 'Sniegs';

  @override
  String get condHeavySnow => 'Stiprs sniegs';

  @override
  String get condSnowGrains => 'Sniega graudi';

  @override
  String get condLightShowers => 'Vietām īslaicīgi līs';

  @override
  String get condShowers => 'Īslaicīgi nokrišņi';

  @override
  String get condViolentShowers => 'Spēcīgas lietusgāzes';

  @override
  String get condLightSnowShowers => 'Vietām īslaicīgi snigs';

  @override
  String get condSnowShowers => 'Īslaicīga snigšana';

  @override
  String get condThunder => 'Pērkona negaisi';

  @override
  String get condThunderHail => 'Pērkona negaiss ar krusu';

  @override
  String get sumSunny => 'Saulains';

  @override
  String get sumMostlySunny => 'Pārsvarā saulains';

  @override
  String get sumMostlyClear => 'Pārsvarā skaidrs';

  @override
  String get sumPartlyCloudy => 'Daļēji mākoņains';
}
