// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get widgetSettings => 'Miniprogrammets\ninnstillinger';

  @override
  String get currentLocation => 'Gjeldende sted';

  @override
  String get addCity => 'Legg til by';

  @override
  String get editLocations => 'Rediger steder';

  @override
  String get myLocations => 'Mine steder';

  @override
  String get settings => 'Innstillinger';

  @override
  String get noLocations => 'Ingen steder er valgt';

  @override
  String get on => 'På';

  @override
  String get off => 'Av';

  @override
  String deleteLocation(Object name) {
    return 'Slett: $name';
  }

  @override
  String get searchHint => 'Angi by eller postnr.';

  @override
  String get noConnection => 'Ingen forbindelse';

  @override
  String get close => 'Lukk';

  @override
  String get done => 'Fullført';

  @override
  String get retry => 'Prøv på nytt';

  @override
  String get menu => 'Meny';

  @override
  String get tools => 'Verktøy';

  @override
  String get lowAccuracy => 'Lav stedsnøyaktighet';

  @override
  String get locationServicesOff => 'Stedstjenester er deaktivert';

  @override
  String get locationRationale =>
      'Været må ha tilgang til enhetens plassering for å kunne gi deg det lokale værvarselet';

  @override
  String get enableLocation => 'Slå på sted';

  @override
  String get allow => 'Gi tilgang';

  @override
  String get removeCurrentLocation => 'Fjern gjeldende sted';

  @override
  String temperatureLabel(Object temp) {
    return 'Gjeldende temperatur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Dagens høyeste: $high, Dagens laveste: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Vind $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, kilde: ';
  }

  @override
  String get poweredByOpenMeteo => 'Værdata: Open-Meteo';

  @override
  String get forecast => 'Værvarsel';

  @override
  String get forecastHeading => 'Værvarsel – topptekst';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Høy: $high. Lav: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Høy: $high. Lav: $low. Mulighet for nedbør: $pop prosent';
  }

  @override
  String get details => 'Detaljer';

  @override
  String get feelsLike => 'Følt temperatur';

  @override
  String get humidity => 'Fuktighet';

  @override
  String get visibility => 'Synlighet';

  @override
  String get uvIndex => 'UV-indeks';

  @override
  String get airQuality => 'Luftkvalitet';

  @override
  String get uvLow => 'Lav';

  @override
  String get uvModerate => 'Moderat';

  @override
  String get uvHigh => 'Høy';

  @override
  String get uvVeryHigh => 'Svært høy';

  @override
  String get uvExtreme => 'Ekstrem';

  @override
  String get aqiGood => 'God';

  @override
  String get aqiFair => 'Grei';

  @override
  String get aqiModerate => 'Moderat';

  @override
  String get aqiPoor => 'Dårlig';

  @override
  String get aqiVeryPoor => 'Svært dårlig';

  @override
  String get aqiExtremelyPoor => 'Ekstremt dårlig';

  @override
  String todayForecast(Object text) {
    return 'I dag - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'I kveld - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'høyeste temperatur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Laveste temperatur $temp';
  }

  @override
  String get summaryWindLight => 'Svak, skiftende vind.';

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
    return 'Sannsynlighet for nedbør $pop %.';
  }

  @override
  String get precipitation => 'Nedbør';

  @override
  String get morning => 'Morgen';

  @override
  String get afternoon => 'Ettermiddag';

  @override
  String get evening => 'Kveld';

  @override
  String get night => 'Natt';

  @override
  String get precipNext2h => 'Nedbør de neste 2 timene:';

  @override
  String get windPressure => 'Vind og trykk';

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
    return 'Soloppgang: $rise. Solnedgang: $set';
  }

  @override
  String get moonPhase0 => 'Nymåne';

  @override
  String get moonPhase1 => 'Voksende sigd';

  @override
  String get moonPhase2 => 'Første kvarter';

  @override
  String get moonPhase3 => 'Voksende måne';

  @override
  String get moonPhase4 => 'Fullmåne';

  @override
  String get moonPhase5 => 'Minkende måne';

  @override
  String get moonPhase6 => 'Siste kvarter';

  @override
  String get moonPhase7 => 'Minkende sigd';

  @override
  String get map => 'Kart';

  @override
  String get mapHeading => 'Kart – topptekst';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellitt';

  @override
  String get openFullMap => 'Åpne kartet i fullskjerm';

  @override
  String get radarScale => 'Nedbørsskala fra 1 til 12 millimeter i timen';

  @override
  String alertsTitle(Object place) {
    return 'Varsler – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Kilde: $source';
  }

  @override
  String get loadError => 'Kan ikke hente været.\nSjekk internettforbindelsen.';

  @override
  String get openPhotoPage => 'Åpne bildets side';

  @override
  String get openOpenMeteo => 'Åpne nettstedet til Open-Meteo';

  @override
  String get tempUnit => 'Måleenheter';

  @override
  String get cellularLimits => 'Grense for mobildata';

  @override
  String get version => 'Versjon';

  @override
  String get dataWifiOnly => 'Kun Wi-Fi – ikke mobildata';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB bilde per dag';
  }

  @override
  String get dataUnlimited => 'Ubegrensede mobildata';

  @override
  String get cellularLimitsInfo =>
      'Begrenser nedlasting av bakgrunnsbilder over mobildata.';

  @override
  String get credits =>
      'Værdata: Open-Meteo.com (CC BY 4.0). Farevarsler: MeteoAlarm / NWS. Kart: © OpenStreetMap, radar: RainViewer, skyer: EUMETSAT. Bilder: Flickr, Openverse, Wikimedia Commons — rettighetene tilhører opphavspersonene.';

  @override
  String get showPhoto => 'Vis bilde';

  @override
  String get showBackground => 'Vis bakgrunn';

  @override
  String get showHighLow => 'Vis maks./min. temperatur';

  @override
  String get location => 'Sted';

  @override
  String get openAppAddPlace => 'Åpne appen og legg til et sted.';

  @override
  String get createWidget => 'Oprett miniprogram';

  @override
  String get noWidgets =>
      'Legg til et miniprogram for været på\nhjemmeskjermbildet ditt';

  @override
  String get widgetClock => 'Pogoda med klokke';

  @override
  String get widgetEmpty => 'Åpne Pogoda-appen';

  @override
  String get condSunny => 'Sol';

  @override
  String get condClear => 'Skyfritt';

  @override
  String get condMostlySunny => 'For det meste sol';

  @override
  String get condMostlyClear => 'For det meste skyfritt';

  @override
  String get condPartlyCloudy => 'Delvis skyet';

  @override
  String get condCloudy => 'Skyet';

  @override
  String get condFog => 'Tåke';

  @override
  String get condRime => 'Underkjølt tåke';

  @override
  String get condLightDrizzle => 'Lett yr';

  @override
  String get condDrizzle => 'Yr';

  @override
  String get condDenseDrizzle => 'Tett yr';

  @override
  String get condFreezingDrizzle => 'Lett frostregn';

  @override
  String get condLightRain => 'Lett regn';

  @override
  String get condRain => 'Regn';

  @override
  String get condHeavyRain => 'Kraftig regn';

  @override
  String get condFreezingRain => 'Frostregn';

  @override
  String get condLightSnow => 'Lett snø';

  @override
  String get condSnow => 'Snø';

  @override
  String get condHeavySnow => 'Kraftig snøvær';

  @override
  String get condSnowGrains => 'Kornsnø';

  @override
  String get condLightShowers => 'Spredte byger';

  @override
  String get condShowers => 'Regnskurer';

  @override
  String get condViolentShowers => 'Kraftige byger';

  @override
  String get condLightSnowShowers => 'Spredte snøbyger';

  @override
  String get condSnowShowers => 'Snøbyger';

  @override
  String get condThunder => 'Tordenvær';

  @override
  String get condThunderHail => 'Tordenvær med hagl';

  @override
  String get sumSunny => 'Sol';

  @override
  String get sumMostlySunny => 'For det meste sol';

  @override
  String get sumMostlyClear => 'For det meste skyfritt';

  @override
  String get sumPartlyCloudy => 'Delvis skyet';
}
