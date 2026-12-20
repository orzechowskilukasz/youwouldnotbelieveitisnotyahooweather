// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get widgetSettings => 'Nastavitve za pripomoček';

  @override
  String get currentLocation => 'Trenutna lokacija';

  @override
  String get addCity => 'Dodaj mesto';

  @override
  String get editLocations => 'Urejanje lokacije';

  @override
  String get myLocations => 'Moje lokacije';

  @override
  String get settings => 'Nastavitve';

  @override
  String get noLocations => 'Izbrana ni nobena lokacija';

  @override
  String get on => 'Vklopljeno';

  @override
  String get off => 'Izklopljeno';

  @override
  String deleteLocation(Object name) {
    return 'Izbriši: $name';
  }

  @override
  String get searchHint => 'Vnesite mesto ali poštno številko';

  @override
  String get noConnection => 'Ni povezave';

  @override
  String get close => 'Zapri';

  @override
  String get done => 'Končano';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get menu => 'Meni';

  @override
  String get tools => 'Orodja';

  @override
  String get lowAccuracy => 'Slaba natančnost lokacije';

  @override
  String get locationServicesOff => 'Lokacijske storitve so onemogočene';

  @override
  String get locationRationale =>
      'Aplikacija Vreme za prikaz lokalne vremenske napovedi potrebuje dostop do lokacije naprave';

  @override
  String get enableLocation => 'Vklopi spremljanje lokacije';

  @override
  String get allow => 'Dovoli dostop';

  @override
  String get removeCurrentLocation => 'Odstrani trenutno lokacijo';

  @override
  String temperatureLabel(Object temp) {
    return 'Trenutna temperatura: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Današnja najvišja temperatura: $high, Današnja najnižja temperatura: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Občutek mraza zaradi vetra $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, vir: ';
  }

  @override
  String get poweredByOpenMeteo => 'Vremenski podatki: Open-Meteo';

  @override
  String get forecast => 'Napoved';

  @override
  String get forecastHeading => 'Rubrika Napovedi';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Najvišje: $high. Najnižje: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Najvišje: $high. Najnižje: $low. Možnost padavin: $pop-odstotna';
  }

  @override
  String get details => 'Podrobnosti';

  @override
  String get feelsLike => 'Zdi se kot';

  @override
  String get humidity => 'Vlažnost';

  @override
  String get visibility => 'Vidljivost';

  @override
  String get uvIndex => 'Indeks UV';

  @override
  String get airQuality => 'Kakovost zraka';

  @override
  String get uvLow => 'Šibek';

  @override
  String get uvModerate => 'Zmeren';

  @override
  String get uvHigh => 'Močan';

  @override
  String get uvVeryHigh => 'Zelo močan';

  @override
  String get uvExtreme => 'Ekstremen';

  @override
  String get aqiGood => 'Dobra';

  @override
  String get aqiFair => 'Sprejemljiva';

  @override
  String get aqiModerate => 'Zmerna';

  @override
  String get aqiPoor => 'Slaba';

  @override
  String get aqiVeryPoor => 'Zelo slaba';

  @override
  String get aqiExtremelyPoor => 'Izjemno slaba';

  @override
  String todayForecast(Object text) {
    return 'Danes – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Nocoj – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'najvišja temperatura $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Najnižja temperatura $temp';
  }

  @override
  String get summaryWindLight => 'Šibek, spremenljiv veter.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Veter iz smeri $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Veter $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Verjetnost padavin $pop %.';
  }

  @override
  String get precipitation => 'Padavine';

  @override
  String get morning => 'Zjutraj';

  @override
  String get afternoon => 'Popoldan';

  @override
  String get evening => 'Zvečer';

  @override
  String get night => 'Noč';

  @override
  String get precipNext2h => 'Padavine v naslednjih 2 urah:';

  @override
  String get windPressure => 'Veter in tlak';

  @override
  String get wind => 'Veter';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Veter: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Sonce in luna';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Sončni vzhod: $rise. Sončni zahod: $set';
  }

  @override
  String get moonPhase0 => 'Mlaj';

  @override
  String get moonPhase1 => 'Naraščajoči srp';

  @override
  String get moonPhase2 => 'Prvi krajec';

  @override
  String get moonPhase3 => 'Naraščajoča luna';

  @override
  String get moonPhase4 => 'Ščip';

  @override
  String get moonPhase5 => 'Pojemajoča luna';

  @override
  String get moonPhase6 => 'Zadnji krajec';

  @override
  String get moonPhase7 => 'Pojemajoči srp';

  @override
  String get map => 'Zemljevid';

  @override
  String get mapHeading => 'Rubrika Zemljevid';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Odpri zemljevid v celozaslonskem načinu';

  @override
  String get radarScale => 'Lestvica padavin od 1 do 12 milimetrov na uro';

  @override
  String alertsTitle(Object place) {
    return 'Opozorila – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Vir: $source';
  }

  @override
  String get loadError =>
      'Vremena ni mogoče pridobiti.\nPreverite internetno povezavo.';

  @override
  String get openPhotoPage => 'Odpri stran fotografije';

  @override
  String get openOpenMeteo => 'Odpri spletno mesto Open-Meteo';

  @override
  String get tempUnit => 'Enote';

  @override
  String get cellularLimits => 'Omejitve mobilnih podatkov';

  @override
  String get version => 'Različica';

  @override
  String get dataWifiOnly => 'Samo Wi-Fi – brez mobilnih podatkov';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB na dan';
  }

  @override
  String get dataUnlimited => 'Neomejen prenos mobilnih podatkov';

  @override
  String get cellularLimitsInfo =>
      'Omeji prenos fotografij za ozadje prek mobilnih podatkov.';

  @override
  String get credits =>
      'Vremenski podatki: Open-Meteo.com (CC BY 4.0). Opozorila: MeteoAlarm / NWS. Zemljevidi: © OpenStreetMap, radar: RainViewer, oblaki: EUMETSAT. Fotografije: Flickr, Openverse, Wikimedia Commons — pravice pripadajo avtorjem.';

  @override
  String get showPhoto => 'Prikaži fotografijo';

  @override
  String get showBackground => 'Prikaži ozadje';

  @override
  String get showHighLow => 'Prikaži najvišjo/najnižjo temperaturo';

  @override
  String get location => 'Lokacija';

  @override
  String get openAppAddPlace => 'Odprite aplikacijo in dodajte kraj.';

  @override
  String get createWidget => 'Ustvari pripomoček';

  @override
  String get noWidgets => 'Dodajte pripomoček za vreme na svoj začetni zaslon';

  @override
  String get widgetClock => 'Pogoda z uro';

  @override
  String get widgetEmpty => 'Odprite aplikacijo Pogoda';

  @override
  String get condSunny => 'Sončno';

  @override
  String get condClear => 'Jasno';

  @override
  String get condMostlySunny => 'Pretežno sončno';

  @override
  String get condMostlyClear => 'Pretežno jasno';

  @override
  String get condPartlyCloudy => 'Delno oblačno';

  @override
  String get condCloudy => 'Oblačno';

  @override
  String get condFog => 'Megla';

  @override
  String get condRime => 'Ledena megla';

  @override
  String get condLightDrizzle => 'Rahlo rosenje';

  @override
  String get condDrizzle => 'Rosenje';

  @override
  String get condDenseDrizzle => 'Gosto rosenje';

  @override
  String get condFreezingDrizzle => 'Ledeno rosenje';

  @override
  String get condLightRain => 'Rahel dež';

  @override
  String get condRain => 'Dež';

  @override
  String get condHeavyRain => 'Močan dež';

  @override
  String get condFreezingRain => 'Ledeni dež';

  @override
  String get condLightSnow => 'Rahlo sneženje';

  @override
  String get condSnow => 'Sneg';

  @override
  String get condHeavySnow => 'Močno sneženje';

  @override
  String get condSnowGrains => 'Zrnat sneg';

  @override
  String get condLightShowers => 'Razpršene plohe';

  @override
  String get condShowers => 'Plohe';

  @override
  String get condViolentShowers => 'Močne plohe';

  @override
  String get condLightSnowShowers => 'Razpršene snežne plohe';

  @override
  String get condSnowShowers => 'Snežne plohe';

  @override
  String get condThunder => 'Neurja';

  @override
  String get condThunderHail => 'Nevihta s točo';

  @override
  String get sumSunny => 'Sončno';

  @override
  String get sumMostlySunny => 'Pretežno sončno';

  @override
  String get sumMostlyClear => 'Pretežno jasno';

  @override
  String get sumPartlyCloudy => 'Delno oblačno';
}
