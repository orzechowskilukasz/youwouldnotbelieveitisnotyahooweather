// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get widgetSettings => 'Widget-Einstellungen';

  @override
  String get currentLocation => 'Aktueller Ort';

  @override
  String get addCity => 'Stadt hinzufügen';

  @override
  String get editLocations => 'Orte bearbeiten';

  @override
  String get myLocations => 'Meine Orte';

  @override
  String get settings => 'Einstellungen';

  @override
  String get noLocations => 'Keine Orte ausgewählt';

  @override
  String get on => 'An';

  @override
  String get off => 'Aus';

  @override
  String deleteLocation(Object name) {
    return 'Löschen: $name';
  }

  @override
  String get searchHint => 'Ort/PLZ eingeben';

  @override
  String get noConnection => 'Keine Verbindung';

  @override
  String get close => 'Schließen';

  @override
  String get done => 'Fertig';

  @override
  String get retry => 'Wiederholen';

  @override
  String get menu => 'Menü';

  @override
  String get tools => 'Extras';

  @override
  String get lowAccuracy => 'Geringe Standortgenauigkeit';

  @override
  String get locationServicesOff => 'Standortdienste sind deaktiviert';

  @override
  String get locationRationale =>
      'Die Wetter-App benötigt zur lokalen Wettervorhersage Zugriff auf den Gerätestandort';

  @override
  String get enableLocation => 'Standort aktivieren';

  @override
  String get allow => 'Zugriff erlauben';

  @override
  String get removeCurrentLocation => 'Aktuellen Standort entfernen';

  @override
  String temperatureLabel(Object temp) {
    return 'Aktuelle Temperatur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Höchste Tagestemperatur: $high, Niedrigste Tagestemperatur: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Windkälte $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, Quelle: ';
  }

  @override
  String get poweredByOpenMeteo => 'Wetterdaten: Open-Meteo';

  @override
  String get forecast => 'Vorhersage';

  @override
  String get forecastHeading => 'Vorhersage – Überschrift';

  @override
  String get fiveDays => '5T';

  @override
  String get tenDays => '10T';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Hoch: $high. Tief: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Hoch: $high. Tief: $low. Niederschlagswahrscheinlichkeit: $pop Prozent';
  }

  @override
  String get details => 'Details';

  @override
  String get feelsLike => 'Gefühlt';

  @override
  String get humidity => 'Luftfeuchtigkeit';

  @override
  String get visibility => 'Sichtweite';

  @override
  String get uvIndex => 'UV-Index';

  @override
  String get airQuality => 'Luftqualität';

  @override
  String get uvLow => 'Tief';

  @override
  String get uvModerate => 'Gemäßigt';

  @override
  String get uvHigh => 'Hoch';

  @override
  String get uvVeryHigh => 'Sehr hoch';

  @override
  String get uvExtreme => 'Extrem';

  @override
  String get aqiGood => 'Gut';

  @override
  String get aqiFair => 'Mäßig gut';

  @override
  String get aqiModerate => 'Mäßig';

  @override
  String get aqiPoor => 'Schlecht';

  @override
  String get aqiVeryPoor => 'Sehr schlecht';

  @override
  String get aqiExtremelyPoor => 'Extrem schlecht';

  @override
  String todayForecast(Object text) {
    return 'Heute – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Heute Abend – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'Höchsttemperatur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Tiefsttemperatur $temp';
  }

  @override
  String get summaryWindLight => 'Schwacher, wechselnder Wind.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Wind aus $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Wind $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Niederschlagswahrscheinlichkeit $pop %.';
  }

  @override
  String get precipitation => 'Niederschlag';

  @override
  String get morning => 'Vormittag';

  @override
  String get afternoon => 'Nachmittag';

  @override
  String get evening => 'Abend';

  @override
  String get night => 'Nacht';

  @override
  String get precipNext2h => 'Niederschlag in den nächsten 2 Stunden:';

  @override
  String get windPressure => 'Wind & Luftdruck';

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
  String get sunMoon => 'Sonne & Mond';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Sonnenaufgang: $rise. Sonnenuntergang: $set';
  }

  @override
  String get moonPhase0 => 'Neumond';

  @override
  String get moonPhase1 => 'Erstes Viertel';

  @override
  String get moonPhase2 => 'Zunehmender Halbmond';

  @override
  String get moonPhase3 => 'Zweites Viertel';

  @override
  String get moonPhase4 => 'Vollmond';

  @override
  String get moonPhase5 => 'Drittes Viertel';

  @override
  String get moonPhase6 => 'Abnehmender Halbmond';

  @override
  String get moonPhase7 => 'Letztes Viertel';

  @override
  String get map => 'Karte';

  @override
  String get mapHeading => 'Kartenüberschrift';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellit';

  @override
  String get openFullMap => 'Karte im Vollbild öffnen';

  @override
  String get radarScale =>
      'Niederschlagsskala von 1 bis 12 Millimeter pro Stunde';

  @override
  String alertsTitle(Object place) {
    return 'Meldungen – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Quelle: $source';
  }

  @override
  String get loadError =>
      'Das Wetter kann nicht abgerufen werden.\nPrüfen Sie Ihre Internetverbindung.';

  @override
  String get openPhotoPage => 'Fotoseite öffnen';

  @override
  String get openOpenMeteo => 'Website von Open-Meteo öffnen';

  @override
  String get tempUnit => 'Einheit';

  @override
  String get cellularLimits => 'Datenvolumenbegrenzungen Mobilfunk';

  @override
  String get version => 'Version';

  @override
  String get dataWifiOnly => 'Nur W-LAN – keine mobilen Daten';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB pro Tag';
  }

  @override
  String get dataUnlimited => 'Unbegrenzte mobile Daten';

  @override
  String get cellularLimitsInfo =>
      'Begrenzt das Laden von Hintergrundfotos über mobile Daten.';

  @override
  String get credits =>
      'Wetterdaten: Open-Meteo.com (CC BY 4.0). Warnungen: MeteoAlarm / NWS. Karten: © OpenStreetMap, Radar: RainViewer, Wolken: EUMETSAT. Fotos: Flickr, Openverse, Wikimedia Commons — Rechte bei den Urhebern.';

  @override
  String get showPhoto => 'Foto anzeigen';

  @override
  String get showBackground => 'Hintergrund';

  @override
  String get showHighLow => 'Höchst-/Tiefsttemperatur anzeigen';

  @override
  String get location => 'Ort';

  @override
  String get openAppAddPlace =>
      'Öffnen Sie die App und fügen Sie einen Ort hinzu.';

  @override
  String get createWidget => 'Widget erstellen';

  @override
  String get noWidgets => 'Wetter-Widget zu Ihrem Startbildschirm hinzufügen';

  @override
  String get widgetClock => 'Pogoda mit Uhr';

  @override
  String get widgetEmpty => 'Öffnen Sie die App Pogoda';

  @override
  String get condSunny => 'Sonnig';

  @override
  String get condClear => 'Heiter';

  @override
  String get condMostlySunny => 'Überwiegend sonnig';

  @override
  String get condMostlyClear => 'Überwiegend heiter';

  @override
  String get condPartlyCloudy => 'Teilweise bewölkt';

  @override
  String get condCloudy => 'Bewölkt';

  @override
  String get condFog => 'Nebel';

  @override
  String get condRime => 'Gefrierender Nebel';

  @override
  String get condLightDrizzle => 'Leichter Nieselregen';

  @override
  String get condDrizzle => 'Sprühregen';

  @override
  String get condDenseDrizzle => 'Starker Nieselregen';

  @override
  String get condFreezingDrizzle => 'Gefrierender Nieselregen';

  @override
  String get condLightRain => 'Leichter Regen';

  @override
  String get condRain => 'Regen';

  @override
  String get condHeavyRain => 'Schwerer Regen';

  @override
  String get condFreezingRain => 'Eisregen';

  @override
  String get condLightSnow => 'Leichter Schneefall';

  @override
  String get condSnow => 'Schnee';

  @override
  String get condHeavySnow => 'Starker Schneefall';

  @override
  String get condSnowGrains => 'Schneegriesel';

  @override
  String get condLightShowers => 'Vereinzelte Schauer';

  @override
  String get condShowers => 'Schauer';

  @override
  String get condViolentShowers => 'Heftige Schauer';

  @override
  String get condLightSnowShowers => 'Vereinzelte Schneeschauer';

  @override
  String get condSnowShowers => 'Schneeschauer';

  @override
  String get condThunder => 'Gewitter';

  @override
  String get condThunderHail => 'Gewitter mit Hagel';

  @override
  String get sumSunny => 'Sonnig';

  @override
  String get sumMostlySunny => 'Überwiegend sonnig';

  @override
  String get sumMostlyClear => 'Überwiegend heiter';

  @override
  String get sumPartlyCloudy => 'Teilweise bewölkt';
}
