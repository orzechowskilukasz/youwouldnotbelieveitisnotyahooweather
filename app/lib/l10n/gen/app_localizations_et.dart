// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get widgetSettings => 'Vidina sätted';

  @override
  String get currentLocation => 'Praegune asukoht';

  @override
  String get addCity => 'Lisa linn';

  @override
  String get editLocations => 'Redigeeri asukohti';

  @override
  String get myLocations => 'Minu asukohad';

  @override
  String get settings => 'Sätted';

  @override
  String get noLocations => 'Ühtegi asukohta pole valitud';

  @override
  String get on => 'Sees';

  @override
  String get off => 'Väljas';

  @override
  String deleteLocation(Object name) {
    return 'Kustuta: $name';
  }

  @override
  String get searchHint => 'Sisestage linn/sihtnumber';

  @override
  String get noConnection => 'Ühendus puudub';

  @override
  String get close => 'Sulge';

  @override
  String get done => 'Valmis';

  @override
  String get retry => 'Proovi uuesti';

  @override
  String get menu => 'Menüü';

  @override
  String get tools => 'Tööriistad';

  @override
  String get lowAccuracy => 'Asukoha määramise täpsus on madal';

  @override
  String get locationServicesOff => 'Asukohateenused on keelatud';

  @override
  String get locationRationale =>
      'Ilmateatel on vaja kohaliku ilmaprognoosi edastamiseks juurdepääsu seadme asukohale';

  @override
  String get enableLocation => 'Lülita asukoht sisse';

  @override
  String get allow => 'Luba juurdepääs';

  @override
  String get removeCurrentLocation => 'Eemalda praegune asukoht';

  @override
  String temperatureLabel(Object temp) {
    return 'Hetketemperatuur: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Tänane kõrgeim temperatuur: $high, Tänane madalaim temperatuur: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Tuulejahedus$temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, allikas: ';
  }

  @override
  String get poweredByOpenMeteo => 'Ilmaandmed: Open-Meteo';

  @override
  String get forecast => 'Prognoos';

  @override
  String get forecastHeading => 'Ilmaprognoosi pealkiri';

  @override
  String get fiveDays => '5 p';

  @override
  String get tenDays => '10 p';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Kõrge: $high. Madal: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Kõrge: $high. Madal: $low. Sademete võimalus: $pop protsenti';
  }

  @override
  String get details => 'Üksikasjad';

  @override
  String get feelsLike => 'Tundub nagu';

  @override
  String get humidity => 'Niiskus';

  @override
  String get visibility => 'Nähtavus';

  @override
  String get uvIndex => 'UV-indeks';

  @override
  String get airQuality => 'Õhu kvaliteet';

  @override
  String get uvLow => 'Madal';

  @override
  String get uvModerate => 'Mõõdukas';

  @override
  String get uvHigh => 'Kõrge';

  @override
  String get uvVeryHigh => 'Väga kõrge';

  @override
  String get uvExtreme => 'Ekstreemne';

  @override
  String get aqiGood => 'Hea';

  @override
  String get aqiFair => 'Rahuldav';

  @override
  String get aqiModerate => 'Mõõdukas';

  @override
  String get aqiPoor => 'Halb';

  @override
  String get aqiVeryPoor => 'Väga halb';

  @override
  String get aqiExtremelyPoor => 'Äärmiselt halb';

  @override
  String todayForecast(Object text) {
    return 'Täna päeval – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Täna õhtul – $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'kõrgeim temperatuur $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Madalaim temperatuur $temp';
  }

  @override
  String get summaryWindLight => 'Nõrk muutlik tuul.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Tuul suunast $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Tuul $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Sademete tõenäosus $pop%.';
  }

  @override
  String get precipitation => 'Sademed';

  @override
  String get morning => 'Hommik';

  @override
  String get afternoon => 'Pärastlõuna';

  @override
  String get evening => 'Õhtu';

  @override
  String get night => 'Öö';

  @override
  String get precipNext2h => 'Sademed järgmise 2 tunni jooksul:';

  @override
  String get windPressure => 'Tuul ja õhurõhk';

  @override
  String get wind => 'Tuul';

  @override
  String get pressure => 'Baromeeter';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Tuul: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Baromeeter: $value $unit.';
  }

  @override
  String get sunMoon => 'Päike ja kuu';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Päikesetõus: $rise. Päikeseloojang: $set';
  }

  @override
  String get moonPhase0 => 'Noorkuu';

  @override
  String get moonPhase1 => 'Kasvav sirp';

  @override
  String get moonPhase2 => 'Esimene veerand';

  @override
  String get moonPhase3 => 'Kasvav kuu';

  @override
  String get moonPhase4 => 'Täiskuu';

  @override
  String get moonPhase5 => 'Kahanev kuu';

  @override
  String get moonPhase6 => 'Viimane veerand';

  @override
  String get moonPhase7 => 'Kahanev sirp';

  @override
  String get map => 'Kaart';

  @override
  String get mapHeading => 'Kaardi pealkiri';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelliit';

  @override
  String get openFullMap => 'Ava kaart täisekraanil';

  @override
  String get radarScale => 'Sademete skaala 1 kuni 12 millimeetrit tunnis';

  @override
  String alertsTitle(Object place) {
    return 'Hoiatused – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Allikas: $source';
  }

  @override
  String get loadError => 'Ilma ei saa laadida.\nKontrolli internetiühendust.';

  @override
  String get openPhotoPage => 'Ava foto lehekülg';

  @override
  String get openOpenMeteo => 'Ava Open-Meteo veebisait';

  @override
  String get tempUnit => 'Ühikud';

  @override
  String get cellularLimits => 'Mobiilse andmeside piirangud';

  @override
  String get version => 'Versioon';

  @override
  String get dataWifiOnly => 'Ainult Wi-Fi – mobiilne andmeside puudub';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB päevas';
  }

  @override
  String get dataUnlimited => 'Piiramatu mobiilne andmeside';

  @override
  String get cellularLimitsInfo =>
      'Piirab taustafotode allalaadimist mobiilse andmeside kaudu.';

  @override
  String get credits =>
      'Ilmaandmed: Open-Meteo.com (CC BY 4.0). Hoiatused: MeteoAlarm / NWS. Kaardid: © OpenStreetMap, radar: RainViewer, pilved: EUMETSAT. Fotod: Flickr, Openverse, Wikimedia Commons — õigused kuuluvad autoritele.';

  @override
  String get showPhoto => 'Kuva foto';

  @override
  String get showBackground => 'Kuva taust';

  @override
  String get showHighLow => 'Kuva kõrgeim/madalaim temperatuur';

  @override
  String get location => 'Asukoht';

  @override
  String get openAppAddPlace => 'Ava rakendus ja lisa koht.';

  @override
  String get createWidget => 'Loo vidin';

  @override
  String get noWidgets => 'Lisage ilmavidin oma avekraanile';

  @override
  String get widgetClock => 'Pogoda kellaga';

  @override
  String get widgetEmpty => 'Ava rakendus Pogoda';

  @override
  String get condSunny => 'Päikesepaisteline';

  @override
  String get condClear => 'Selge';

  @override
  String get condMostlySunny => 'Enamasti päikesepaisteline';

  @override
  String get condMostlyClear => 'Enamasti selge';

  @override
  String get condPartlyCloudy => 'Kohati pilves';

  @override
  String get condCloudy => 'Pilvine';

  @override
  String get condFog => 'Udu';

  @override
  String get condRime => 'Jäätuv udu';

  @override
  String get condLightDrizzle => 'Nõrk uduvihm';

  @override
  String get condDrizzle => 'Uduvihm';

  @override
  String get condDenseDrizzle => 'Tihe uduvihm';

  @override
  String get condFreezingDrizzle => 'Jäine uduvihm';

  @override
  String get condLightRain => 'Nõrk vihm';

  @override
  String get condRain => 'Vihm';

  @override
  String get condHeavyRain => 'Tugev vihm';

  @override
  String get condFreezingRain => 'Jäine vihm';

  @override
  String get condLightSnow => 'Nõrk lumesadu';

  @override
  String get condSnow => 'Lumi';

  @override
  String get condHeavySnow => 'Tugev lumesadu';

  @override
  String get condSnowGrains => 'Lumeterad';

  @override
  String get condLightShowers => 'Hajutatud paduvihm';

  @override
  String get condShowers => 'Paduvihm';

  @override
  String get condViolentShowers => 'Tugevad hoovihmad';

  @override
  String get condLightSnowShowers => 'Hajutatud lumesadu';

  @override
  String get condSnowShowers => 'Lumesadu';

  @override
  String get condThunder => 'Äikesetormid';

  @override
  String get condThunderHail => 'Äike rahega';

  @override
  String get sumSunny => 'Päikesepaisteline';

  @override
  String get sumMostlySunny => 'Enamasti päikesepaisteline';

  @override
  String get sumMostlyClear => 'Enamasti selge';

  @override
  String get sumPartlyCloudy => 'Kohati pilves';
}
