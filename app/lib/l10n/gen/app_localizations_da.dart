// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get widgetSettings => 'Widget-indstillinger';

  @override
  String get currentLocation => 'Aktuel lokalitet';

  @override
  String get addCity => 'Tilføj by';

  @override
  String get editLocations => 'Rediger lokaliteter';

  @override
  String get myLocations => 'Mine lokaliteter';

  @override
  String get settings => 'Indstillinger';

  @override
  String get noLocations => 'Ingen lokaliteter er valgt';

  @override
  String get on => 'Til';

  @override
  String get off => 'Fra';

  @override
  String deleteLocation(Object name) {
    return 'Slet: $name';
  }

  @override
  String get searchHint => 'Indtast by eller postnr.';

  @override
  String get noConnection => 'Ingen forbindelse';

  @override
  String get close => 'Luk';

  @override
  String get done => 'Færdig';

  @override
  String get retry => 'Prøv igen';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Værktøjer';

  @override
  String get lowAccuracy => 'Lav nøjagtighed af din placering';

  @override
  String get locationServicesOff => 'Placeringstjenester er deaktiveret';

  @override
  String get locationRationale =>
      'Vejret skal kunne få adgang til din enheds placering for at levere dine lokale vejrudsigt';

  @override
  String get enableLocation => 'Slå placering til';

  @override
  String get allow => 'Giv adgang';

  @override
  String get removeCurrentLocation => 'Fjern aktuel placering';

  @override
  String temperatureLabel(Object temp) {
    return 'Aktuel temperatur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Højeste i dag: $high, Laveste i dag: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Vindkøling $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, kilde: ';
  }

  @override
  String get poweredByOpenMeteo => 'Vejrdata: Open-Meteo';

  @override
  String get forecast => 'Vejrudsigt';

  @override
  String get forecastHeading => 'Overskrift til vejrudsigt';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Høj: $high. Lav: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Høj: $high. Lav: $low. Chance for nedbør: $pop procent';
  }

  @override
  String get details => 'Detaljer';

  @override
  String get feelsLike => 'Føles som';

  @override
  String get humidity => 'Fugtighed';

  @override
  String get visibility => 'Sigtbarhed';

  @override
  String get uvIndex => 'UV-indeks';

  @override
  String get airQuality => 'Luftkvalitet';

  @override
  String get uvLow => 'Lavt';

  @override
  String get uvModerate => 'Moderat';

  @override
  String get uvHigh => 'Højt';

  @override
  String get uvVeryHigh => 'Meget højt';

  @override
  String get uvExtreme => 'Ekstremt';

  @override
  String get aqiGood => 'God';

  @override
  String get aqiFair => 'Rimelig';

  @override
  String get aqiModerate => 'Moderat';

  @override
  String get aqiPoor => 'Dårlig';

  @override
  String get aqiVeryPoor => 'Meget dårlig';

  @override
  String get aqiExtremelyPoor => 'Ekstremt dårlig';

  @override
  String todayForecast(Object text) {
    return 'I dag - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'I aften - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'højeste temperatur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Laveste temperatur $temp';
  }

  @override
  String get summaryWindLight => 'Svag, skiftende vind.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vind fra $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vind $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Sandsynlighed for nedbør $pop %.';
  }

  @override
  String get precipitation => 'Nedbør';

  @override
  String get morning => 'Morgen';

  @override
  String get afternoon => 'Eftermiddag';

  @override
  String get evening => 'Aften';

  @override
  String get night => 'Nat';

  @override
  String get precipNext2h => 'Nedbør inden for 2 timer:';

  @override
  String get windPressure => 'Vind og tryk';

  @override
  String get wind => 'Vind';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vind: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Sol og måne';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Solopgang: $rise. Solnedgang: $set';
  }

  @override
  String get moonPhase0 => 'Nymåne';

  @override
  String get moonPhase1 => 'Tiltagende segl';

  @override
  String get moonPhase2 => 'Første kvarter';

  @override
  String get moonPhase3 => 'Tiltagende måne';

  @override
  String get moonPhase4 => 'Fuldmåne';

  @override
  String get moonPhase5 => 'Aftagende måne';

  @override
  String get moonPhase6 => 'Sidste kvarter';

  @override
  String get moonPhase7 => 'Aftagende segl';

  @override
  String get map => 'Kort';

  @override
  String get mapHeading => 'Overskrift for kort';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellit';

  @override
  String get openFullMap => 'Åbn kortet i fuld skærm';

  @override
  String get radarScale => 'Nedbørsskala fra 1 til 12 millimeter i timen';

  @override
  String alertsTitle(Object place) {
    return 'Adviseringer – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Kilde: $source';
  }

  @override
  String get loadError =>
      'Vejret kan ikke hentes.\nTjek din internetforbindelse.';

  @override
  String get openPhotoPage => 'Åbn billedets side';

  @override
  String get openOpenMeteo => 'Åbn Open-Meteos websted';

  @override
  String get tempUnit => 'Enheder';

  @override
  String get cellularLimits => 'Mobildatagrænser';

  @override
  String get version => 'Version';

  @override
  String get dataWifiOnly => 'Kun Wi-Fi – ingen mobildata';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB pr. dag';
  }

  @override
  String get dataUnlimited => 'Ubegrænset mobildata';

  @override
  String get cellularLimitsInfo =>
      'Begrænser download af baggrundsbilleder via mobildata.';

  @override
  String get credits =>
      'Vejrdata: Open-Meteo.com (CC BY 4.0). Varsler: MeteoAlarm / NWS. Kort: © OpenStreetMap, radar: RainViewer, skyer: EUMETSAT. Billeder: Flickr, Openverse, Wikimedia Commons — rettighederne tilhører ophavsmændene.';

  @override
  String get showPhoto => 'Vis billede';

  @override
  String get showBackground => 'Vis baggrund';

  @override
  String get showHighLow => 'Vis maks/min temperatur';

  @override
  String get location => 'Lokalitet';

  @override
  String get openAppAddPlace => 'Åbn appen, og tilføj et sted.';

  @override
  String get createWidget => 'Opret Widget';

  @override
  String get noWidgets => 'Føj en vejr-widget til dit startskærmbillede';

  @override
  String get widgetClock => 'Pogoda med ur';

  @override
  String get widgetEmpty => 'Åbn appen Pogoda';

  @override
  String get condSunny => 'Solrigt';

  @override
  String get condClear => 'Klart';

  @override
  String get condMostlySunny => 'Mest solrigt';

  @override
  String get condMostlyClear => 'Mest klart';

  @override
  String get condPartlyCloudy => 'Delvist skyet';

  @override
  String get condCloudy => 'Skyet';

  @override
  String get condFog => 'Tåge';

  @override
  String get condRime => 'Frostdis';

  @override
  String get condLightDrizzle => 'Let støvregn';

  @override
  String get condDrizzle => 'Støvregn';

  @override
  String get condDenseDrizzle => 'Tæt støvregn';

  @override
  String get condFreezingDrizzle => 'Frysende støvregn';

  @override
  String get condLightRain => 'Let regn';

  @override
  String get condRain => 'Regn';

  @override
  String get condHeavyRain => 'Kraftig regn';

  @override
  String get condFreezingRain => 'Isslag';

  @override
  String get condLightSnow => 'Let sne';

  @override
  String get condSnow => 'Sne';

  @override
  String get condHeavySnow => 'Kraftigt snefald';

  @override
  String get condSnowGrains => 'Snekorn';

  @override
  String get condLightShowers => 'Spredte byger';

  @override
  String get condShowers => 'Byger';

  @override
  String get condViolentShowers => 'Kraftige byger';

  @override
  String get condLightSnowShowers => 'Spredte snebyger';

  @override
  String get condSnowShowers => 'Snebyger';

  @override
  String get condThunder => 'Tordenbyger';

  @override
  String get condThunderHail => 'Tordenvejr med hagl';

  @override
  String get sumSunny => 'Solrigt';

  @override
  String get sumMostlySunny => 'Mest solrigt';

  @override
  String get sumMostlyClear => 'Mest klart';

  @override
  String get sumPartlyCloudy => 'Delvist skyet';
}
