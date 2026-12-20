// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get widgetSettings => 'Widget beállítások';

  @override
  String get currentLocation => 'Jelenlegi hely';

  @override
  String get addCity => 'Város felv.';

  @override
  String get editLocations => 'Hely szerkesztése';

  @override
  String get myLocations => 'Saját helyek';

  @override
  String get settings => 'Beállítások';

  @override
  String get noLocations => 'Nincs hely kiválasztva';

  @override
  String get on => 'Be';

  @override
  String get off => 'Ki';

  @override
  String deleteLocation(Object name) {
    return '$name törlése';
  }

  @override
  String get searchHint => 'Város/irányítósz. megad.';

  @override
  String get noConnection => 'Nincs kapcsolat';

  @override
  String get close => 'Bezárás';

  @override
  String get done => 'Kész';

  @override
  String get retry => 'Újra';

  @override
  String get menu => 'Menü';

  @override
  String get tools => 'Eszközök';

  @override
  String get lowAccuracy => 'A helymeghatározás pontatlan';

  @override
  String get locationServicesOff =>
      'A helymeghatározási szolgáltatás le van tiltva.';

  @override
  String get locationRationale =>
      'A helyi előrejelzés megadásához az Időjárás alkalmazásnak hozzá kell férnie eszközének helyadataihoz.';

  @override
  String get enableLocation => 'Helyadatok bekapcsolása';

  @override
  String get allow => 'Hozzáférés engedélyezése';

  @override
  String get removeCurrentLocation => 'Aktuális helyadatok eltávolítása';

  @override
  String temperatureLabel(Object temp) {
    return 'Jelenlegi hőmérséklet: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Mai csúcsérték: $high, Mai legalacsonyabb érték: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Érzékelt hőmérséklet: $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, forrás: ';
  }

  @override
  String get poweredByOpenMeteo => 'Időjárási adatok: Open-Meteo';

  @override
  String get forecast => 'Előrejelzés';

  @override
  String get forecastHeading => 'Előrejelzés fejléc';

  @override
  String get fiveDays => '5n';

  @override
  String get tenDays => '10n';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Legmagasabb: $high. Legalacsonyabb: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Legmagasabb: $high. Legalacsonyabb: $low. Csapadék valószínűsége: $pop százalék';
  }

  @override
  String get details => 'Részletek';

  @override
  String get feelsLike => 'Érzékelt';

  @override
  String get humidity => 'Páratartalom';

  @override
  String get visibility => 'Látási viszonyok';

  @override
  String get uvIndex => 'UV-sugárzás';

  @override
  String get airQuality => 'Levegőminőség';

  @override
  String get uvLow => 'Alacsony';

  @override
  String get uvModerate => 'Mérsékelt';

  @override
  String get uvHigh => 'Magas';

  @override
  String get uvVeryHigh => 'Nagyon magas';

  @override
  String get uvExtreme => 'Extrém magas';

  @override
  String get aqiGood => 'Jó';

  @override
  String get aqiFair => 'Megfelelő';

  @override
  String get aqiModerate => 'Mérsékelt';

  @override
  String get aqiPoor => 'Rossz';

  @override
  String get aqiVeryPoor => 'Nagyon rossz';

  @override
  String get aqiExtremelyPoor => 'Rendkívül rossz';

  @override
  String todayForecast(Object text) {
    return 'Ma - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Ma este - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'legmagasabb hőmérséklet $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Legalacsonyabb hőmérséklet $temp';
  }

  @override
  String get summaryWindLight => 'Gyenge, változó irányú szél.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir felől fújó szél, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Szél $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Csapadék valószínűsége $pop%.';
  }

  @override
  String get precipitation => 'Csapadék';

  @override
  String get morning => 'Reggel';

  @override
  String get afternoon => 'Délután';

  @override
  String get evening => 'Este';

  @override
  String get night => 'Éjjel';

  @override
  String get precipNext2h => 'Csapadék a következő 2 órában:';

  @override
  String get windPressure => 'Szél és légnyomás';

  @override
  String get wind => 'Szél';

  @override
  String get pressure => 'Barométer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Szél: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barométer: $value $unit.';
  }

  @override
  String get sunMoon => 'Nap és Hold';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Napkelte: $rise. Napnyugta: $set';
  }

  @override
  String get moonPhase0 => 'Újhold';

  @override
  String get moonPhase1 => 'Növekvő sarló';

  @override
  String get moonPhase2 => 'Első negyed';

  @override
  String get moonPhase3 => 'Növekvő hold';

  @override
  String get moonPhase4 => 'Telihold';

  @override
  String get moonPhase5 => 'Fogyó hold';

  @override
  String get moonPhase6 => 'Utolsó negyed';

  @override
  String get moonPhase7 => 'Fogyó sarló';

  @override
  String get map => 'Térkép';

  @override
  String get mapHeading => 'Térkép fejléc';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Műhold';

  @override
  String get openFullMap => 'Térkép megnyitása teljes képernyőn';

  @override
  String get radarScale => 'Csapadékskála óránként 1–12 milliméterig';

  @override
  String alertsTitle(Object place) {
    return 'Riasztások – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Forrás: $source';
  }

  @override
  String get loadError =>
      'Nem sikerült lekérni az időjárást.\nEllenőrizze az internetkapcsolatot.';

  @override
  String get openPhotoPage => 'A fénykép oldalának megnyitása';

  @override
  String get openOpenMeteo => 'Az Open-Meteo webhelyének megnyitása';

  @override
  String get tempUnit => 'Mértékegységek';

  @override
  String get cellularLimits => 'Mobiladatkorlátok';

  @override
  String get version => 'Verzió';

  @override
  String get dataWifiOnly => 'Csak Wi-Fi – nincs mobil adatforgalom';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB naponta';
  }

  @override
  String get dataUnlimited => 'Korlátlan mobil adatforgalom';

  @override
  String get cellularLimitsInfo =>
      'Korlátozza a háttérképek letöltését mobilinterneten.';

  @override
  String get credits =>
      'Időjárási adatok: Open-Meteo.com (CC BY 4.0). Figyelmeztetések: MeteoAlarm / NWS. Térképek: © OpenStreetMap, radar: RainViewer, felhők: EUMETSAT. Fényképek: Flickr, Openverse, Wikimedia Commons — a jogok a szerzőket illetik.';

  @override
  String get showPhoto => 'Fénykép megjelenítése';

  @override
  String get showBackground => 'Háttér megjelenítése';

  @override
  String get showHighLow => 'Max./Min. hőmérséklet mutatása';

  @override
  String get location => 'Hely';

  @override
  String get openAppAddPlace =>
      'Nyissa meg az alkalmazást, és adjon hozzá egy helyet.';

  @override
  String get createWidget => 'Widget létrehozása';

  @override
  String get noWidgets => 'Időjárás-előrejelző hozzáadása a kezdőképernyőhöz';

  @override
  String get widgetClock => 'Pogoda órával';

  @override
  String get widgetEmpty => 'Nyissa meg a Pogoda alkalmazást';

  @override
  String get condSunny => 'Napos';

  @override
  String get condClear => 'Derűs';

  @override
  String get condMostlySunny => 'Túlnyomórészt napos';

  @override
  String get condMostlyClear => 'Túlnyomórészt derült';

  @override
  String get condPartlyCloudy => 'Részben borús';

  @override
  String get condCloudy => 'Borús';

  @override
  String get condFog => 'Köd';

  @override
  String get condRime => 'Zúzmarás köd';

  @override
  String get condLightDrizzle => 'Gyenge szitálás';

  @override
  String get condDrizzle => 'Szitálás';

  @override
  String get condDenseDrizzle => 'Erős szitálás';

  @override
  String get condFreezingDrizzle => 'Ónos szitálás';

  @override
  String get condLightRain => 'Gyenge eső';

  @override
  String get condRain => 'Eső';

  @override
  String get condHeavyRain => 'Zuhogó eső';

  @override
  String get condFreezingRain => 'Ónos eső';

  @override
  String get condLightSnow => 'Gyenge havazás';

  @override
  String get condSnow => 'Hóesés';

  @override
  String get condHeavySnow => 'Erős havazás';

  @override
  String get condSnowGrains => 'Hódara';

  @override
  String get condLightShowers => 'Szórványos záporok';

  @override
  String get condShowers => 'Záporok';

  @override
  String get condViolentShowers => 'Heves záporok';

  @override
  String get condLightSnowShowers => 'Szórványos hóesés';

  @override
  String get condSnowShowers => 'Hózáporok';

  @override
  String get condThunder => 'Zivatarok';

  @override
  String get condThunderHail => 'Zivatar jégesővel';

  @override
  String get sumSunny => 'Napos';

  @override
  String get sumMostlySunny => 'Túlnyomórészt napos';

  @override
  String get sumMostlyClear => 'Túlnyomórészt derült';

  @override
  String get sumPartlyCloudy => 'Részben borús';
}
