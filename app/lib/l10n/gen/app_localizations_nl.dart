// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get widgetSettings => 'Widgetinstellingen';

  @override
  String get currentLocation => 'Huidige locatie';

  @override
  String get addCity => 'Plaats toevoegen';

  @override
  String get editLocations => 'Locaties bewerken';

  @override
  String get myLocations => 'Mijn locaties';

  @override
  String get settings => 'Instellingen';

  @override
  String get noLocations => 'Geen locaties geselecteerd';

  @override
  String get on => 'Aan';

  @override
  String get off => 'Uit';

  @override
  String deleteLocation(Object name) {
    return 'Verwijderen: $name';
  }

  @override
  String get searchHint => 'Vul plaats of postcode in';

  @override
  String get noConnection => 'Geen verbinding';

  @override
  String get close => 'Sluiten';

  @override
  String get done => 'Gereed';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Extra';

  @override
  String get lowAccuracy => 'Accuraatheid locatie slecht';

  @override
  String get locationServicesOff => 'Locatieservices zijn uitgeschakeld';

  @override
  String get locationRationale =>
      'Weer heeft toegang nodig tot de locatie van je apparaat om de lokale voorspelling te kunnen geven';

  @override
  String get enableLocation => 'Locatie inschakelen';

  @override
  String get allow => 'Toegang toestaan';

  @override
  String get removeCurrentLocation => 'Huidige locatie verwijderen';

  @override
  String temperatureLabel(Object temp) {
    return 'Huidige temperatuur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Maximum vandaag: $high, Minimum vandaag: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Gevoelstemperatuur $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, bron: ';
  }

  @override
  String get poweredByOpenMeteo => 'Weergegevens: Open-Meteo';

  @override
  String get forecast => 'Verwachting';

  @override
  String get forecastHeading => 'Kop verwachting';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Maximaal: $high. Minimaal: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Maximaal: $high. Minimaal: $low. Kans op neerslag: $pop procent';
  }

  @override
  String get details => 'Details';

  @override
  String get feelsLike => 'Gevoelstemperatuur';

  @override
  String get humidity => 'Vochtigheid';

  @override
  String get visibility => 'Zicht';

  @override
  String get uvIndex => 'UV-index';

  @override
  String get airQuality => 'Luchtkwaliteit';

  @override
  String get uvLow => 'Laag';

  @override
  String get uvModerate => 'Gematigd';

  @override
  String get uvHigh => 'Hoog';

  @override
  String get uvVeryHigh => 'Zeer hoog';

  @override
  String get uvExtreme => 'Extreem';

  @override
  String get aqiGood => 'Goed';

  @override
  String get aqiFair => 'Redelijk';

  @override
  String get aqiModerate => 'Matig';

  @override
  String get aqiPoor => 'Slecht';

  @override
  String get aqiVeryPoor => 'Zeer slecht';

  @override
  String get aqiExtremelyPoor => 'Extreem slecht';

  @override
  String todayForecast(Object text) {
    return 'Vandaag - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Vannacht - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'maximumtemperatuur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Minimumtemperatuur $temp';
  }

  @override
  String get summaryWindLight => 'Zwakke, veranderlijke wind.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Wind uit $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Wind $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Kans op neerslag $pop%.';
  }

  @override
  String get precipitation => 'Neerslag';

  @override
  String get morning => '\'s Ochtends';

  @override
  String get afternoon => '\'s Middags';

  @override
  String get evening => '\'s Avonds';

  @override
  String get night => '\'s Nachts';

  @override
  String get precipNext2h => 'Neerslag in de komende 2 uur:';

  @override
  String get windPressure => 'Wind en luchtdruk';

  @override
  String get wind => 'Wind';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Wind: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Zon en maan';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Zonsopgang: $rise. Zonsondergang: $set';
  }

  @override
  String get moonPhase0 => 'Nieuwe maan';

  @override
  String get moonPhase1 => 'Jonge maansikkel';

  @override
  String get moonPhase2 => 'Eerste kwartier';

  @override
  String get moonPhase3 => 'Wassende maan';

  @override
  String get moonPhase4 => 'Volle maan';

  @override
  String get moonPhase5 => 'Afnemende maan';

  @override
  String get moonPhase6 => 'Driekwart';

  @override
  String get moonPhase7 => 'Asgrauwe maan';

  @override
  String get map => 'Kaart';

  @override
  String get mapHeading => 'Kop kaart';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelliet';

  @override
  String get openFullMap => 'Kaart openen op volledig scherm';

  @override
  String get radarScale => 'Neerslagschaal van 1 tot 12 millimeter per uur';

  @override
  String alertsTitle(Object place) {
    return 'Waarschuwingen – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Bron: $source';
  }

  @override
  String get loadError =>
      'Kan het weer niet ophalen.\nControleer je internetverbinding.';

  @override
  String get openPhotoPage => 'Fotopagina openen';

  @override
  String get openOpenMeteo => 'Website van Open-Meteo openen';

  @override
  String get tempUnit => 'Eenheden';

  @override
  String get cellularLimits => 'Beperkt gegevensverkeer';

  @override
  String get version => 'Versie';

  @override
  String get dataWifiOnly => 'Alleen Wi-Fi - geen gegevensverkeer';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB per dag';
  }

  @override
  String get dataUnlimited => 'Onbeperkt gegevensverkeer';

  @override
  String get cellularLimitsInfo =>
      'Beperkt het downloaden van achtergrondfoto\'s via mobiele data.';

  @override
  String get credits =>
      'Weergegevens: Open-Meteo.com (CC BY 4.0). Waarschuwingen: MeteoAlarm / NWS. Kaarten: © OpenStreetMap, radar: RainViewer, bewolking: EUMETSAT. Foto\'s: Flickr, Openverse, Wikimedia Commons — rechten bij de makers.';

  @override
  String get showPhoto => 'Foto weergeven';

  @override
  String get showBackground => 'Achtergrond weergeven';

  @override
  String get showHighLow => 'Max/min. temperatuur weergeven';

  @override
  String get location => 'Locatie';

  @override
  String get openAppAddPlace => 'Open de app en voeg een plaats toe.';

  @override
  String get createWidget => 'Widget maken';

  @override
  String get noWidgets => 'Voeg een weerwidget toe aan je startscherm';

  @override
  String get widgetClock => 'Pogoda met klok';

  @override
  String get widgetEmpty => 'Open de app Pogoda';

  @override
  String get condSunny => 'Zonnig';

  @override
  String get condClear => 'Helder';

  @override
  String get condMostlySunny => 'Overwegend zonnig';

  @override
  String get condMostlyClear => 'Overwegend helder';

  @override
  String get condPartlyCloudy => 'Deels bewolkt';

  @override
  String get condCloudy => 'Bewolkt';

  @override
  String get condFog => 'Mist';

  @override
  String get condRime => 'Aanvriezende mist';

  @override
  String get condLightDrizzle => 'Lichte motregen';

  @override
  String get condDrizzle => 'Motregen';

  @override
  String get condDenseDrizzle => 'Dichte motregen';

  @override
  String get condFreezingDrizzle => 'Lichte ijzel';

  @override
  String get condLightRain => 'Lichte regen';

  @override
  String get condRain => 'Regen';

  @override
  String get condHeavyRain => 'Zware regen';

  @override
  String get condFreezingRain => 'Regen met ijzel';

  @override
  String get condLightSnow => 'Lichte sneeuw';

  @override
  String get condSnow => 'Sneeuw';

  @override
  String get condHeavySnow => 'Zware sneeuwval';

  @override
  String get condSnowGrains => 'Motsneeuw';

  @override
  String get condLightShowers => 'Kans op buien';

  @override
  String get condShowers => 'Buien';

  @override
  String get condViolentShowers => 'Hevige buien';

  @override
  String get condLightSnowShowers => 'Kans op sneeuwbuien';

  @override
  String get condSnowShowers => 'Sneeuwbuien';

  @override
  String get condThunder => 'Onweer';

  @override
  String get condThunderHail => 'Onweer met hagel';

  @override
  String get sumSunny => 'Zonnig';

  @override
  String get sumMostlySunny => 'Overwegend zonnig';

  @override
  String get sumMostlyClear => 'Overwegend helder';

  @override
  String get sumPartlyCloudy => 'Deels bewolkt';
}
