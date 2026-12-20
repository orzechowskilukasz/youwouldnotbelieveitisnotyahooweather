// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get widgetSettings => 'Widgetinställningar';

  @override
  String get currentLocation => 'Aktuell plats';

  @override
  String get addCity => 'Lägg till ort';

  @override
  String get editLocations => 'Redigera platser';

  @override
  String get myLocations => 'Mina platser';

  @override
  String get settings => 'Inställningar';

  @override
  String get noLocations => 'Inga platser har valts';

  @override
  String get on => 'På';

  @override
  String get off => 'Av';

  @override
  String deleteLocation(Object name) {
    return 'Ta bort: $name';
  }

  @override
  String get searchHint => 'Ange ort eller postnummer';

  @override
  String get noConnection => 'Ingen anslutning';

  @override
  String get close => 'Stäng';

  @override
  String get done => 'Klar';

  @override
  String get retry => 'Försök igen';

  @override
  String get menu => 'Meny';

  @override
  String get tools => 'Verktyg';

  @override
  String get lowAccuracy => 'Låg platsnoggrannhet';

  @override
  String get locationServicesOff => 'Platstjänster har inaktiverats';

  @override
  String get locationRationale =>
      'Väder behöver åtkomst till enhetens plats för att kunna tillhandahålla din lokala prognos';

  @override
  String get enableLocation => 'Slå på plats';

  @override
  String get allow => 'Tillåt åtkomst';

  @override
  String get removeCurrentLocation => 'Ta bort nuvarande position';

  @override
  String temperatureLabel(Object temp) {
    return 'Aktuell temperatur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Dagens högsta temperatur: $high, Dagens lägsta temperatur: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Vindavkylning $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, källa: ';
  }

  @override
  String get poweredByOpenMeteo => 'Väderdata: Open-Meteo';

  @override
  String get forecast => 'Prognos';

  @override
  String get forecastHeading => 'Prognosrubrik';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Högsta: $high. Lägsta: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Högsta: $high. Lägsta: $low. Nederbördsrisk: $pop procent';
  }

  @override
  String get details => 'Mer information';

  @override
  String get feelsLike => 'Känns som';

  @override
  String get humidity => 'Luftfuktighet';

  @override
  String get visibility => 'Sikt';

  @override
  String get uvIndex => 'UV-index';

  @override
  String get airQuality => 'Luftkvalitet';

  @override
  String get uvLow => 'Lågt';

  @override
  String get uvModerate => 'Måttligt';

  @override
  String get uvHigh => 'Högt';

  @override
  String get uvVeryHigh => 'Mycket högt';

  @override
  String get uvExtreme => 'Extremt';

  @override
  String get aqiGood => 'Bra';

  @override
  String get aqiFair => 'Godtagbar';

  @override
  String get aqiModerate => 'Måttlig';

  @override
  String get aqiPoor => 'Dålig';

  @override
  String get aqiVeryPoor => 'Mycket dålig';

  @override
  String get aqiExtremelyPoor => 'Extremt dålig';

  @override
  String todayForecast(Object text) {
    return 'I dag – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'I kväll – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'högsta temperatur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Lägsta temperatur $temp';
  }

  @override
  String get summaryWindLight => 'Svag, växlande vind.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vind från $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vind $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Risk för nederbörd $pop %.';
  }

  @override
  String get precipitation => 'Nederbörd';

  @override
  String get morning => 'Morgon';

  @override
  String get afternoon => 'Eftermiddag';

  @override
  String get evening => 'Kväll';

  @override
  String get night => 'Natt';

  @override
  String get precipNext2h => 'Nederbörd de närmaste 2 timmarna:';

  @override
  String get windPressure => 'Vind och tryck';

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
  String get sunMoon => 'Sol och måne';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Soluppgång: $rise. Solnedgång: $set';
  }

  @override
  String get moonPhase0 => 'Nymåne';

  @override
  String get moonPhase1 => 'Tilltagande skära';

  @override
  String get moonPhase2 => 'Första kvarteret';

  @override
  String get moonPhase3 => 'Tilltagande måne';

  @override
  String get moonPhase4 => 'Fullmåne';

  @override
  String get moonPhase5 => 'Avtagande måne';

  @override
  String get moonPhase6 => 'Sista kvarteret';

  @override
  String get moonPhase7 => 'Avtagande skära';

  @override
  String get map => 'Karta';

  @override
  String get mapHeading => 'Kartrubrik';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellit';

  @override
  String get openFullMap => 'Öppna kartan i helskärm';

  @override
  String get radarScale =>
      'Nederbördsskala från 1 till 12 millimeter per timme';

  @override
  String alertsTitle(Object place) {
    return 'Aviseringar – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Källa: $source';
  }

  @override
  String get loadError =>
      'Det gick inte att hämta vädret.\nKontrollera internetanslutningen.';

  @override
  String get openPhotoPage => 'Öppna bildens sida';

  @override
  String get openOpenMeteo => 'Öppna Open-Meteos webbplats';

  @override
  String get tempUnit => 'Enheter';

  @override
  String get cellularLimits => 'Begränsad mobildata';

  @override
  String get version => 'Version';

  @override
  String get dataWifiOnly => 'Endast Wifi – Ingen mobildata';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB per dag';
  }

  @override
  String get dataUnlimited => 'Obegränsad mobildata';

  @override
  String get cellularLimitsInfo =>
      'Begränsar nedladdning av bakgrundsbilder via mobildata.';

  @override
  String get credits =>
      'Väderdata: Open-Meteo.com (CC BY 4.0). Varningar: MeteoAlarm / NWS. Kartor: © OpenStreetMap, radar: RainViewer, moln: EUMETSAT. Bilder: Flickr, Openverse, Wikimedia Commons — rättigheterna tillhör upphovspersonerna.';

  @override
  String get showPhoto => 'Visa bild';

  @override
  String get showBackground => 'Visa bakgrund';

  @override
  String get showHighLow => 'Visa max/min-temperatur';

  @override
  String get location => 'Plats';

  @override
  String get openAppAddPlace => 'Öppna appen och lägg till en plats.';

  @override
  String get createWidget => 'Skapa widget';

  @override
  String get noWidgets => 'Lägg till en väderwidget på din startsida';

  @override
  String get widgetClock => 'Pogoda med klocka';

  @override
  String get widgetEmpty => 'Öppna appen Pogoda';

  @override
  String get condSunny => 'Soligt';

  @override
  String get condClear => 'Klart';

  @override
  String get condMostlySunny => 'Övervägande sol';

  @override
  String get condMostlyClear => 'Övervägande klart';

  @override
  String get condPartlyCloudy => 'Delvis molnigt';

  @override
  String get condCloudy => 'Molnigt';

  @override
  String get condFog => 'Dimma';

  @override
  String get condRime => 'Underkyld dimma';

  @override
  String get condLightDrizzle => 'Lätt duggregn';

  @override
  String get condDrizzle => 'Duggregn';

  @override
  String get condDenseDrizzle => 'Tätt duggregn';

  @override
  String get condFreezingDrizzle => 'Underkylt duggregn';

  @override
  String get condLightRain => 'Lätt regn';

  @override
  String get condRain => 'Regn';

  @override
  String get condHeavyRain => 'Kraftigt regn';

  @override
  String get condFreezingRain => 'Underkylt regn';

  @override
  String get condLightSnow => 'Lätt snöfall';

  @override
  String get condSnow => 'Snö';

  @override
  String get condHeavySnow => 'Kraftigt snöfall';

  @override
  String get condSnowGrains => 'Kornsnö';

  @override
  String get condLightShowers => 'Spridda skurar';

  @override
  String get condShowers => 'Skurar';

  @override
  String get condViolentShowers => 'Kraftiga skurar';

  @override
  String get condLightSnowShowers => 'Spridda snöbyar';

  @override
  String get condSnowShowers => 'Snöbyar';

  @override
  String get condThunder => 'Åskoväder';

  @override
  String get condThunderHail => 'Åska med hagel';

  @override
  String get sumSunny => 'Soligt';

  @override
  String get sumMostlySunny => 'Övervägande sol';

  @override
  String get sumMostlyClear => 'Övervägande klart';

  @override
  String get sumPartlyCloudy => 'Delvis molnigt';
}
