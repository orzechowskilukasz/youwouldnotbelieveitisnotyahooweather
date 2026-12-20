// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get widgetSettings => 'Impostazioni del widget';

  @override
  String get currentLocation => 'Località corrente';

  @override
  String get addCity => 'Aggiungi città';

  @override
  String get editLocations => 'Modifica località';

  @override
  String get myLocations => 'Le mie località';

  @override
  String get settings => 'Impostazioni';

  @override
  String get noLocations => 'Nessuna località selezionata';

  @override
  String get on => 'Sì';

  @override
  String get off => 'No';

  @override
  String deleteLocation(Object name) {
    return 'Elimina: $name';
  }

  @override
  String get searchHint => 'Inserisci la città o il CAP';

  @override
  String get noConnection => 'Nessuna connessione';

  @override
  String get close => 'Chiudi';

  @override
  String get done => 'Fatto';

  @override
  String get retry => 'Riprova';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Strumenti';

  @override
  String get lowAccuracy => 'Precisione della posizione bassa';

  @override
  String get locationServicesOff =>
      'I servizi di localizzazione sono disattivati';

  @override
  String get locationRationale =>
      'Meteo deve accedere alla posizione del tuo dispositivo per offrirti le previsioni locali';

  @override
  String get enableLocation => 'Attiva i servizi di localizzazione';

  @override
  String get allow => 'Autorizza accesso';

  @override
  String get removeCurrentLocation => 'Rimuovi la località corrente';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura corrente: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Temperatura massima giornaliera: $high, Temperatura minima giornaliera: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Wind chill $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, fonte: ';
  }

  @override
  String get poweredByOpenMeteo => 'Dati meteo: Open-Meteo';

  @override
  String get forecast => 'Previsioni';

  @override
  String get forecastHeading => 'Titolo previsioni';

  @override
  String get fiveDays => '5gg';

  @override
  String get tenDays => '10gg';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Massima: $high. Minima: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Massima: $high. Minima: $low. Possibilità di precipitazioni: $pop percento';
  }

  @override
  String get details => 'Dettagli';

  @override
  String get feelsLike => 'Temperatura percepita';

  @override
  String get humidity => 'Umidità';

  @override
  String get visibility => 'Visibilità';

  @override
  String get uvIndex => 'Indice UV';

  @override
  String get airQuality => 'Qualità dell\'aria';

  @override
  String get uvLow => 'Bassa';

  @override
  String get uvModerate => 'Moderata';

  @override
  String get uvHigh => 'Alta';

  @override
  String get uvVeryHigh => 'Molto alta';

  @override
  String get uvExtreme => 'Estrema';

  @override
  String get aqiGood => 'Buona';

  @override
  String get aqiFair => 'Discreta';

  @override
  String get aqiModerate => 'Moderata';

  @override
  String get aqiPoor => 'Scadente';

  @override
  String get aqiVeryPoor => 'Molto scadente';

  @override
  String get aqiExtremelyPoor => 'Estremamente scadente';

  @override
  String todayForecast(Object text) {
    return 'Oggi - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Stanotte - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'massima $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Minima $temp';
  }

  @override
  String get summaryWindLight => 'Vento debole e variabile.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vento da $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vento $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilità di precipitazioni $pop%.';
  }

  @override
  String get precipitation => 'Precipitazioni';

  @override
  String get morning => 'Mattino';

  @override
  String get afternoon => 'Pomeriggio';

  @override
  String get evening => 'Sera';

  @override
  String get night => 'Notte';

  @override
  String get precipNext2h => 'Precipitazioni nelle prossime 2 ore:';

  @override
  String get windPressure => 'Vento e pressione';

  @override
  String get wind => 'Vento';

  @override
  String get pressure => 'Barometro';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vento: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometro: $value $unit.';
  }

  @override
  String get sunMoon => 'Sole e luna';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Alba: $rise. Tramonto: $set';
  }

  @override
  String get moonPhase0 => 'Luna nuova';

  @override
  String get moonPhase1 => 'Luna crescente';

  @override
  String get moonPhase2 => 'Primo quarto';

  @override
  String get moonPhase3 => 'Gibbosa crescente';

  @override
  String get moonPhase4 => 'Luna piena';

  @override
  String get moonPhase5 => 'Gibbosa calante';

  @override
  String get moonPhase6 => 'Terzo quarto';

  @override
  String get moonPhase7 => 'Luna calante';

  @override
  String get map => 'Mappa';

  @override
  String get mapHeading => 'Intestazione Mappa';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellite';

  @override
  String get openFullMap => 'Apri la mappa a schermo intero';

  @override
  String get radarScale =>
      'Scala delle precipitazioni da 1 a 12 millimetri all\'ora';

  @override
  String alertsTitle(Object place) {
    return 'Allerte – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Fonte: $source';
  }

  @override
  String get loadError =>
      'Impossibile ottenere il meteo.\nControlla la connessione a Internet.';

  @override
  String get openPhotoPage => 'Apri la pagina della foto';

  @override
  String get openOpenMeteo => 'Apri il sito di Open-Meteo';

  @override
  String get tempUnit => 'Unità';

  @override
  String get cellularLimits => 'Limiti dati cellulare';

  @override
  String get version => 'Versione';

  @override
  String get dataWifiOnly => 'Solo Wi-Fi - nessuna rete dati cellulare';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB al giorno';
  }

  @override
  String get dataUnlimited => 'Dati cellulare illimitati';

  @override
  String get cellularLimitsInfo =>
      'Limita il download delle foto di sfondo con i dati mobili.';

  @override
  String get credits =>
      'Dati meteo: Open-Meteo.com (CC BY 4.0). Allerte: MeteoAlarm / NWS. Mappe: © OpenStreetMap, radar: RainViewer, nuvole: EUMETSAT. Foto: Flickr, Openverse, Wikimedia Commons — i diritti appartengono agli autori.';

  @override
  String get showPhoto => 'Mostra foto';

  @override
  String get showBackground => 'Mostra lo sfondo';

  @override
  String get showHighLow => 'Mostra temperatura max/min';

  @override
  String get location => 'Località';

  @override
  String get openAppAddPlace => 'Apri l\'app e aggiungi un luogo.';

  @override
  String get createWidget => 'Crea widget';

  @override
  String get noWidgets => 'Aggiungi un widget meteo alla schermata Home';

  @override
  String get widgetClock => 'Pogoda con orologio';

  @override
  String get widgetEmpty => 'Apri l\'app Pogoda';

  @override
  String get condSunny => 'Sole';

  @override
  String get condClear => 'Sereno';

  @override
  String get condMostlySunny => 'Prevalentemente soleggiato';

  @override
  String get condMostlyClear => 'Prevalentemente sereno';

  @override
  String get condPartlyCloudy => 'Parzialmente nuvoloso';

  @override
  String get condCloudy => 'Nuvoloso';

  @override
  String get condFog => 'Nebbia';

  @override
  String get condRime => 'Nebbia gelata';

  @override
  String get condLightDrizzle => 'Pioviggine debole';

  @override
  String get condDrizzle => 'Pioviggine';

  @override
  String get condDenseDrizzle => 'Pioviggine fitta';

  @override
  String get condFreezingDrizzle => 'Pioviggine congelantesi';

  @override
  String get condLightRain => 'Pioggia debole';

  @override
  String get condRain => 'Pioggia';

  @override
  String get condHeavyRain => 'Forti piogge';

  @override
  String get condFreezingRain => 'Pioggia congelantesi';

  @override
  String get condLightSnow => 'Neve debole';

  @override
  String get condSnow => 'Neve';

  @override
  String get condHeavySnow => 'Forti nevicate';

  @override
  String get condSnowGrains => 'Neve granulosa';

  @override
  String get condLightShowers => 'Rovesci isolati';

  @override
  String get condShowers => 'Rovesci';

  @override
  String get condViolentShowers => 'Rovesci violenti';

  @override
  String get condLightSnowShowers => 'Brevi nevicate sparse';

  @override
  String get condSnowShowers => 'Brevi nevicate';

  @override
  String get condThunder => 'Temporali';

  @override
  String get condThunderHail => 'Temporale con grandine';

  @override
  String get sumSunny => 'Sole';

  @override
  String get sumMostlySunny => 'Prevalentemente soleggiato';

  @override
  String get sumMostlyClear => 'Prevalentemente sereno';

  @override
  String get sumPartlyCloudy => 'Parzialmente nuvoloso';
}
