// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovak (`sk`).
class AppLocalizationsSk extends AppLocalizations {
  AppLocalizationsSk([String locale = 'sk']) : super(locale);

  @override
  String get widgetSettings => 'Nastavenia widgetu';

  @override
  String get currentLocation => 'Aktuálne miesto';

  @override
  String get addCity => 'Pridať mesto';

  @override
  String get editLocations => 'Upraviť miesta';

  @override
  String get myLocations => 'Moje miesta';

  @override
  String get settings => 'Nastavenia';

  @override
  String get noLocations => 'Nevybrali ste žiadne miesto';

  @override
  String get on => 'Zap.';

  @override
  String get off => 'Vyp.';

  @override
  String deleteLocation(Object name) {
    return 'Vymazať: $name';
  }

  @override
  String get searchHint => 'Zadajte mesto alebo PSČ';

  @override
  String get noConnection => 'Žiadne pripojenie';

  @override
  String get close => 'Zavrieť';

  @override
  String get done => 'Hotovo';

  @override
  String get retry => 'Skúsiť znova';

  @override
  String get menu => 'Ponuka';

  @override
  String get tools => 'Nástroje';

  @override
  String get lowAccuracy => 'Nízka presnosť polohy';

  @override
  String get locationServicesOff => 'Lokalizačné služby sú vypnuté';

  @override
  String get locationRationale =>
      'Počasie potrebuje na poskytovanie lokálnych predpovedí prístup k polohe vášho zariadenia';

  @override
  String get enableLocation => 'Zapnúť polohu';

  @override
  String get allow => 'Povoliť prístup';

  @override
  String get removeCurrentLocation => 'Odstrániť aktuálne miesto';

  @override
  String temperatureLabel(Object temp) {
    return 'Aktuálna teplota: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Najvyššia dnešná teplota: $high, Najnižšia dnešná teplota: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Mrazivý vietor $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, zdroj: ';
  }

  @override
  String get poweredByOpenMeteo => 'Údaje o počasí: Open-Meteo';

  @override
  String get forecast => 'Predpoveď';

  @override
  String get forecastHeading => 'Hlavička predpovede';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Najvyššia: $high. Najnižšia: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Najvyššia: $high. Najnižšia: $low. Pravdepodobnosť zrážok: $pop perc.';
  }

  @override
  String get details => 'Podrobnosti';

  @override
  String get feelsLike => 'Pocitová teplota';

  @override
  String get humidity => 'Vlhkosť';

  @override
  String get visibility => 'Viditeľnosť';

  @override
  String get uvIndex => 'UV index';

  @override
  String get airQuality => 'Kvalita ovzdušia';

  @override
  String get uvLow => 'Nízke';

  @override
  String get uvModerate => 'Stredné';

  @override
  String get uvHigh => 'Vysoké';

  @override
  String get uvVeryHigh => 'Veľmi vysoké';

  @override
  String get uvExtreme => 'Extrémne';

  @override
  String get aqiGood => 'Dobrá';

  @override
  String get aqiFair => 'Uspokojivá';

  @override
  String get aqiModerate => 'Mierna';

  @override
  String get aqiPoor => 'Zlá';

  @override
  String get aqiVeryPoor => 'Veľmi zlá';

  @override
  String get aqiExtremelyPoor => 'Mimoriadne zlá';

  @override
  String todayForecast(Object text) {
    return 'Dnes – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Dnes v noci – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'najvyššia teplota $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Najnižšia teplota $temp';
  }

  @override
  String get summaryWindLight => 'Slabý premenlivý vietor.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vietor od $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vietor $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Pravdepodobnosť zrážok $pop %.';
  }

  @override
  String get precipitation => 'Zrážky';

  @override
  String get morning => 'Ráno';

  @override
  String get afternoon => 'Poobede';

  @override
  String get evening => 'Večer';

  @override
  String get night => 'V noci';

  @override
  String get precipNext2h => 'Zrážky v nasledujúcich 2 hodinách:';

  @override
  String get windPressure => 'Vietor a tlak';

  @override
  String get wind => 'Vietor';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vietor: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Slnko a mesiac';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Východ slnka: $rise. Západ slnka: $set.';
  }

  @override
  String get moonPhase0 => 'Nov';

  @override
  String get moonPhase1 => 'Dorastajúci kosáčik';

  @override
  String get moonPhase2 => 'Prvá štvrtka';

  @override
  String get moonPhase3 => 'Dorastajúci Mesiac';

  @override
  String get moonPhase4 => 'Spln';

  @override
  String get moonPhase5 => 'Ubúdajúci Mesiac';

  @override
  String get moonPhase6 => 'Tretia štvrtka';

  @override
  String get moonPhase7 => 'Ubúdajúci kosáčik';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Hlavička mapy';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Otvoriť mapu na celú obrazovku';

  @override
  String get radarScale => 'Stupnica zrážok od 1 do 12 milimetrov za hodinu';

  @override
  String alertsTitle(Object place) {
    return 'Upozornenia – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Zdroj: $source';
  }

  @override
  String get loadError =>
      'Počasie nie je možné načítať.\nSkontrolujte pripojenie na internet.';

  @override
  String get openPhotoPage => 'Otvoriť stránku fotografie';

  @override
  String get openOpenMeteo => 'Otvoriť web Open-Meteo';

  @override
  String get tempUnit => 'Jednotky';

  @override
  String get cellularLimits => 'Obmedzenia mobilných dát';

  @override
  String get version => 'Verzia';

  @override
  String get dataWifiOnly => 'Len Wi-Fi – žiadne mobilné dáta';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB za deň';
  }

  @override
  String get dataUnlimited => 'Neobmedzené mobilné dáta';

  @override
  String get cellularLimitsInfo =>
      'Obmedzuje sťahovanie fotografií na pozadí cez mobilné dáta.';

  @override
  String get credits =>
      'Údaje o počasí: Open-Meteo.com (CC BY 4.0). Výstrahy: MeteoAlarm / NWS. Mapy: © OpenStreetMap, radar: RainViewer, oblačnosť: EUMETSAT. Fotografie: Flickr, Openverse, Wikimedia Commons — práva patria autorom.';

  @override
  String get showPhoto => 'Zobraziť fotografiu';

  @override
  String get showBackground => 'Zobraziť pozadie';

  @override
  String get showHighLow => 'Zobraziť max./min. teplotu';

  @override
  String get location => 'Miesto';

  @override
  String get openAppAddPlace => 'Otvorte aplikáciu a pridajte miesto.';

  @override
  String get createWidget => 'Vytvoriť widget';

  @override
  String get noWidgets => 'Pridajte si widget s počasím na domovskú obrazovku';

  @override
  String get widgetClock => 'Pogoda s hodinami';

  @override
  String get widgetEmpty => 'Otvorte aplikáciu Pogoda';

  @override
  String get condSunny => 'Slnečno';

  @override
  String get condClear => 'Jasno';

  @override
  String get condMostlySunny => 'Prevažne slnečno';

  @override
  String get condMostlyClear => 'Prevažne jasno';

  @override
  String get condPartlyCloudy => 'Polooblačno';

  @override
  String get condCloudy => 'Zamračené';

  @override
  String get condFog => 'Hmla';

  @override
  String get condRime => 'Mrznúca hmla';

  @override
  String get condLightDrizzle => 'Slabé mrholenie';

  @override
  String get condDrizzle => 'Mrholenie';

  @override
  String get condDenseDrizzle => 'Silné mrholenie';

  @override
  String get condFreezingDrizzle => 'Mrznúce mrholenie';

  @override
  String get condLightRain => 'Slabý dážď';

  @override
  String get condRain => 'Dážď';

  @override
  String get condHeavyRain => 'Výdatný dážď';

  @override
  String get condFreezingRain => 'Mrznúci dážď';

  @override
  String get condLightSnow => 'Slabé sneženie';

  @override
  String get condSnow => 'Sneh';

  @override
  String get condHeavySnow => 'Husté sneženie';

  @override
  String get condSnowGrains => 'Snehové zrná';

  @override
  String get condLightShowers => 'Miestne prehánky';

  @override
  String get condShowers => 'Prehánky';

  @override
  String get condViolentShowers => 'Prudké prehánky';

  @override
  String get condLightSnowShowers => 'Miestne snehové prehánky';

  @override
  String get condSnowShowers => 'Snehové prehánky';

  @override
  String get condThunder => 'Búrky';

  @override
  String get condThunderHail => 'Búrka s krupobitím';

  @override
  String get sumSunny => 'Slnečno';

  @override
  String get sumMostlySunny => 'Prevažne slnečno';

  @override
  String get sumMostlyClear => 'Prevažne jasno';

  @override
  String get sumPartlyCloudy => 'Polooblačno';
}
