// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get widgetSettings => 'Nastavení widgetu';

  @override
  String get currentLocation => 'Aktuální místo';

  @override
  String get addCity => 'Přidat město';

  @override
  String get editLocations => 'Upravit místa';

  @override
  String get myLocations => 'Moje místa';

  @override
  String get settings => 'Nastavení';

  @override
  String get noLocations => 'Nevybráno žádné místo';

  @override
  String get on => 'Zapnuto';

  @override
  String get off => 'Vypnuto';

  @override
  String deleteLocation(Object name) {
    return 'Odstranit: $name';
  }

  @override
  String get searchHint => 'Uveďte město nebo PSČ';

  @override
  String get noConnection => 'Připojení není k dispozici';

  @override
  String get close => 'Zavřít';

  @override
  String get done => 'Hotovo';

  @override
  String get retry => 'Opakovat';

  @override
  String get menu => 'Nabídka';

  @override
  String get tools => 'Nástroje';

  @override
  String get lowAccuracy => 'Nízká přesnost polohy';

  @override
  String get locationServicesOff => 'Služby zjišťování polohy jsou zakázané.';

  @override
  String get locationRationale =>
      'Služba Počasí potřebuje přístup k poloze zařízení, aby mohla poskytovat místní předpověď.';

  @override
  String get enableLocation => 'Zapnout zjišťování polohy';

  @override
  String get allow => 'Povolit přístup';

  @override
  String get removeCurrentLocation => 'Odebrat aktuální polohu';

  @override
  String temperatureLabel(Object temp) {
    return 'Aktuální teplota: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Dnešní maxima: $high, Dnešní minima: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Pocitová teplota $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, zdroj: ';
  }

  @override
  String get poweredByOpenMeteo => 'Data o počasí: Open-Meteo';

  @override
  String get forecast => 'Předpověď';

  @override
  String get forecastHeading => 'Záhlaví předpovědi';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Maxima: $high. Minima: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Maxima: $high. Minima: $low. Pravděpodobnost srážek: $pop procent';
  }

  @override
  String get details => 'Podrobnosti';

  @override
  String get feelsLike => 'Pocitově';

  @override
  String get humidity => 'Vlhkost';

  @override
  String get visibility => 'Viditelnost';

  @override
  String get uvIndex => 'UV index';

  @override
  String get airQuality => 'Kvalita ovzduší';

  @override
  String get uvLow => 'Nízké';

  @override
  String get uvModerate => 'Střední';

  @override
  String get uvHigh => 'Vysoké';

  @override
  String get uvVeryHigh => 'Velmi vysoké';

  @override
  String get uvExtreme => 'Extrémní';

  @override
  String get aqiGood => 'Dobrá';

  @override
  String get aqiFair => 'Uspokojivá';

  @override
  String get aqiModerate => 'Mírná';

  @override
  String get aqiPoor => 'Špatná';

  @override
  String get aqiVeryPoor => 'Velmi špatná';

  @override
  String get aqiExtremelyPoor => 'Extrémně špatná';

  @override
  String todayForecast(Object text) {
    return 'Dnes - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Dnes večer - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'nejvyšší teplota $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Nejnižší teplota $temp';
  }

  @override
  String get summaryWindLight => 'Slabý proměnlivý vítr.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vítr od $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vítr $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Pravděpodobnost srážek $pop %.';
  }

  @override
  String get precipitation => 'Srážky';

  @override
  String get morning => 'Ráno';

  @override
  String get afternoon => 'Odpoledne';

  @override
  String get evening => 'Večer';

  @override
  String get night => 'Noc';

  @override
  String get precipNext2h => 'Srážky v příštích 2 hodinách:';

  @override
  String get windPressure => 'Vítr a tlak';

  @override
  String get wind => 'Vítr';

  @override
  String get pressure => 'Barometr';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vítr: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometr: $value $unit.';
  }

  @override
  String get sunMoon => 'Slunce a měsíc';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Východ slunce: $rise. Západ slunce: $set';
  }

  @override
  String get moonPhase0 => 'Nov';

  @override
  String get moonPhase1 => 'Dorůstající srpek';

  @override
  String get moonPhase2 => 'První čtvrť';

  @override
  String get moonPhase3 => 'Dorůstající měsíc';

  @override
  String get moonPhase4 => 'Úplněk';

  @override
  String get moonPhase5 => 'Couvající měsíc';

  @override
  String get moonPhase6 => 'Poslední čtvrť';

  @override
  String get moonPhase7 => 'Couvající srpek';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Záhlaví mapy';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Otevřít mapu na celou obrazovku';

  @override
  String get radarScale => 'Stupnice srážek od 1 do 12 milimetrů za hodinu';

  @override
  String alertsTitle(Object place) {
    return 'Výstrahy – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Zdroj: $source';
  }

  @override
  String get loadError =>
      'Počasí nelze načíst.\nZkontrolujte připojení k internetu.';

  @override
  String get openPhotoPage => 'Otevřít stránku fotografie';

  @override
  String get openOpenMeteo => 'Otevřít web Open-Meteo';

  @override
  String get tempUnit => 'Jednotky';

  @override
  String get cellularLimits => 'Omezení mobilních dat';

  @override
  String get version => 'Verze';

  @override
  String get dataWifiOnly => 'Pouze Wi-Fi – žádná mobilní data';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB/den';
  }

  @override
  String get dataUnlimited => 'Neomezená mobilní data';

  @override
  String get cellularLimitsInfo =>
      'Omezuje stahování fotografií na pozadí přes mobilní data.';

  @override
  String get credits =>
      'Data o počasí: Open-Meteo.com (CC BY 4.0). Výstrahy: MeteoAlarm / NWS. Mapy: © OpenStreetMap, radar: RainViewer, oblačnost: EUMETSAT. Fotografie: Flickr, Openverse, Wikimedia Commons — práva náleží autorům.';

  @override
  String get showPhoto => 'Zobrazit fotografii';

  @override
  String get showBackground => 'Zobrazit pozadí';

  @override
  String get showHighLow => 'Zobrazit max./min. teplotu';

  @override
  String get location => 'Místo';

  @override
  String get openAppAddPlace => 'Otevřete aplikaci a přidejte místo.';

  @override
  String get createWidget => 'Vytvořit widget';

  @override
  String get noWidgets => 'Přidejte si widget počasí na svou domovskou stránku';

  @override
  String get widgetClock => 'Pogoda s hodinami';

  @override
  String get widgetEmpty => 'Otevřete aplikaci Pogoda';

  @override
  String get condSunny => 'Slunečno';

  @override
  String get condClear => 'Jasno';

  @override
  String get condMostlySunny => 'Většinou slunečno';

  @override
  String get condMostlyClear => 'Většinou jasno';

  @override
  String get condPartlyCloudy => 'Oblačno';

  @override
  String get condCloudy => 'Zataženo';

  @override
  String get condFog => 'Mlha';

  @override
  String get condRime => 'Mrznoucí mlha';

  @override
  String get condLightDrizzle => 'Slabé mrholení';

  @override
  String get condDrizzle => 'Mrholení';

  @override
  String get condDenseDrizzle => 'Silné mrholení';

  @override
  String get condFreezingDrizzle => 'Mrznoucí mrholení';

  @override
  String get condLightRain => 'Slabý déšť';

  @override
  String get condRain => 'Déšť';

  @override
  String get condHeavyRain => 'Vydatný déšť';

  @override
  String get condFreezingRain => 'Mrznoucí déšť';

  @override
  String get condLightSnow => 'Slabé sněžení';

  @override
  String get condSnow => 'Sníh';

  @override
  String get condHeavySnow => 'Vydatné sněžení';

  @override
  String get condSnowGrains => 'Sněhová zrna';

  @override
  String get condLightShowers => 'Místní přeháňky';

  @override
  String get condShowers => 'Přeháňky';

  @override
  String get condViolentShowers => 'Prudké přeháňky';

  @override
  String get condLightSnowShowers => 'Místní sněhové přeháňky';

  @override
  String get condSnowShowers => 'Sněhové přeháňky';

  @override
  String get condThunder => 'Bouřky';

  @override
  String get condThunderHail => 'Bouřka s krupobitím';

  @override
  String get sumSunny => 'Slunečno';

  @override
  String get sumMostlySunny => 'Většinou slunečno';

  @override
  String get sumMostlyClear => 'Většinou jasno';

  @override
  String get sumPartlyCloudy => 'Oblačno';
}
