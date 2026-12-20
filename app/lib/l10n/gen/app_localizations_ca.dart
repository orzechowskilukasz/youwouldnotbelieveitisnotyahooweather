// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get widgetSettings => 'Configuració de la miniaplicació';

  @override
  String get currentLocation => 'Ubicació actual';

  @override
  String get addCity => 'Afegeix ciutat';

  @override
  String get editLocations => 'Edita ubicacions';

  @override
  String get myLocations => 'Les meves ubicacions';

  @override
  String get settings => 'Configuració';

  @override
  String get noLocations => 'No hi ha ubicacions seleccionades';

  @override
  String get on => 'Activat';

  @override
  String get off => 'Desactivat';

  @override
  String deleteLocation(Object name) {
    return 'Suprimeix: $name';
  }

  @override
  String get searchHint => 'Introduïu ciutat o CP';

  @override
  String get noConnection => 'Sense connexió';

  @override
  String get close => 'Tanca';

  @override
  String get done => 'Fet';

  @override
  String get retry => 'Torna-ho a provar';

  @override
  String get menu => 'Menú';

  @override
  String get tools => 'Eines';

  @override
  String get lowAccuracy => 'La precisió de la ubicació és baixa';

  @override
  String get locationServicesOff => 'Els serveis d”ubicació estan desactivats';

  @override
  String get locationRationale =>
      'Weather ha d”accedir a la ubicació del vostre dispositiu per proporcionar la previsió meteorològica local';

  @override
  String get enableLocation => 'Activa la ubicació';

  @override
  String get allow => 'Permet l”accés';

  @override
  String get removeCurrentLocation => 'Suprimeix la ubicació actual';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura actual: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Màxima d’avui: $high, Mínima d’avui: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Sensació tèrmica $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, font: ';
  }

  @override
  String get poweredByOpenMeteo => 'Dades meteorològiques: Open-Meteo';

  @override
  String get forecast => 'Previsió';

  @override
  String get forecastHeading => 'Capçalera de Previsió';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Alt: $high. Baix: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Alt: $high. Baix: $low. Possibilitat de precipitacions: $pop per cent';
  }

  @override
  String get details => 'Detalls';

  @override
  String get feelsLike => 'Sensació';

  @override
  String get humidity => 'Humitat';

  @override
  String get visibility => 'Visibilitat';

  @override
  String get uvIndex => 'Índex UV';

  @override
  String get airQuality => 'Qualitat de l\'aire';

  @override
  String get uvLow => 'Baix';

  @override
  String get uvModerate => 'Moderat';

  @override
  String get uvHigh => 'Alt';

  @override
  String get uvVeryHigh => 'Molt alt';

  @override
  String get uvExtreme => 'Extrem';

  @override
  String get aqiGood => 'Bona';

  @override
  String get aqiFair => 'Raonable';

  @override
  String get aqiModerate => 'Moderada';

  @override
  String get aqiPoor => 'Dolenta';

  @override
  String get aqiVeryPoor => 'Molt dolenta';

  @override
  String get aqiExtremelyPoor => 'Extremadament dolenta';

  @override
  String todayForecast(Object text) {
    return 'Avui - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Aquest vespre - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'màxima de $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Mínima de $temp';
  }

  @override
  String get summaryWindLight => 'Vent fluix i variable.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vent del $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vent de $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilitat de precipitació del $pop%.';
  }

  @override
  String get precipitation => 'Precipitació';

  @override
  String get morning => 'Matí';

  @override
  String get afternoon => 'Tarda';

  @override
  String get evening => 'Vespre';

  @override
  String get night => 'Nit';

  @override
  String get precipNext2h => 'Precipitació en les pròximes 2 hores:';

  @override
  String get windPressure => 'Vent i pressió';

  @override
  String get wind => 'Vent';

  @override
  String get pressure => 'Baròmetre';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vent: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Baròmetre: $value $unit.';
  }

  @override
  String get sunMoon => 'Sol i lluna';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Sortida del sol: $rise. Posta del sol: $set';
  }

  @override
  String get moonPhase0 => 'Lluna nova';

  @override
  String get moonPhase1 => 'Lluna creixent';

  @override
  String get moonPhase2 => 'Quart creixent';

  @override
  String get moonPhase3 => 'Gibosa creixent';

  @override
  String get moonPhase4 => 'Lluna plena';

  @override
  String get moonPhase5 => 'Gibosa minvant';

  @override
  String get moonPhase6 => 'Quart minvant';

  @override
  String get moonPhase7 => 'Lluna minvant';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Capçalera de Mapa';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satèl·lit';

  @override
  String get openFullMap => 'Obre el mapa a pantalla completa';

  @override
  String get radarScale =>
      'Escala de precipitació d\'1 a 12 mil·límetres per hora';

  @override
  String alertsTitle(Object place) {
    return 'Alertes – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Font: $source';
  }

  @override
  String get loadError =>
      'No es pot obtenir el temps.\nComprova la connexió a internet.';

  @override
  String get openPhotoPage => 'Obre la pàgina de la foto';

  @override
  String get openOpenMeteo => 'Obre el web d\'Open-Meteo';

  @override
  String get tempUnit => 'Unitats';

  @override
  String get cellularLimits => 'Límits de dades mòbils';

  @override
  String get version => 'Versió';

  @override
  String get dataWifiOnly => 'Només Wi-Fi (no dades mòbils)';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB per dia';
  }

  @override
  String get dataUnlimited => 'Dades mòbils il·limitades';

  @override
  String get cellularLimitsInfo =>
      'Limita la baixada de fotos de fons amb dades mòbils.';

  @override
  String get credits =>
      'Dades meteorològiques: Open-Meteo.com (CC BY 4.0). Avisos: MeteoAlarm / NWS. Mapes: © OpenStreetMap, radar: RainViewer, núvols: EUMETSAT. Fotos: Flickr, Openverse, Wikimedia Commons — els drets pertanyen als autors.';

  @override
  String get showPhoto => 'Mostra la foto';

  @override
  String get showBackground => 'Mostra el fons';

  @override
  String get showHighLow => 'Mostra temperatura màx./mín.';

  @override
  String get location => 'Ubicació';

  @override
  String get openAppAddPlace => 'Obre l\'aplicació i afegeix un lloc.';

  @override
  String get createWidget => 'Crea miniaplicació';

  @override
  String get noWidgets =>
      'Com afegir una miniaplicació del temps a la pantalla d’inici';

  @override
  String get widgetClock => 'Pogoda amb rellotge';

  @override
  String get widgetEmpty => 'Obre l\'aplicació Pogoda';

  @override
  String get condSunny => 'Assolellat';

  @override
  String get condClear => 'Clar';

  @override
  String get condMostlySunny => 'Majoritàriament assolellat';

  @override
  String get condMostlyClear => 'Majoritàriament clar';

  @override
  String get condPartlyCloudy => 'Parcialment ennuvolat';

  @override
  String get condCloudy => 'Ennuvolat';

  @override
  String get condFog => 'Boira';

  @override
  String get condRime => 'Boira gebradora';

  @override
  String get condLightDrizzle => 'Plugim feble';

  @override
  String get condDrizzle => 'Plugim';

  @override
  String get condDenseDrizzle => 'Plugim intens';

  @override
  String get condFreezingDrizzle => 'Plugim gelant';

  @override
  String get condLightRain => 'Pluja feble';

  @override
  String get condRain => 'Pluja';

  @override
  String get condHeavyRain => 'Pluja intensa';

  @override
  String get condFreezingRain => 'Pluja gelant';

  @override
  String get condLightSnow => 'Neu feble';

  @override
  String get condSnow => 'Neu';

  @override
  String get condHeavySnow => 'Neu intensa';

  @override
  String get condSnowGrains => 'Neu granulada';

  @override
  String get condLightShowers => 'Xàfecs dispersos';

  @override
  String get condShowers => 'Xàfecs';

  @override
  String get condViolentShowers => 'Ruixats violents';

  @override
  String get condLightSnowShowers => 'Xàfecs de neu dispersos';

  @override
  String get condSnowShowers => 'Xàfecs de neu';

  @override
  String get condThunder => 'Tempestes';

  @override
  String get condThunderHail => 'Tempesta amb calamarsa';

  @override
  String get sumSunny => 'Assolellat';

  @override
  String get sumMostlySunny => 'Majoritàriament assolellat';

  @override
  String get sumMostlyClear => 'Majoritàriament clar';

  @override
  String get sumPartlyCloudy => 'Parcialment ennuvolat';
}
