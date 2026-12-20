// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get widgetSettings => 'Postavke widgeta';

  @override
  String get currentLocation => 'Trenutna lokacija';

  @override
  String get addCity => 'Dodaj grad';

  @override
  String get editLocations => 'Uredi lokacije';

  @override
  String get myLocations => 'Moje lokacije';

  @override
  String get settings => 'Postavke';

  @override
  String get noLocations => 'Nema odabranih lokacija';

  @override
  String get on => 'Uključeno';

  @override
  String get off => 'Isključeno';

  @override
  String deleteLocation(Object name) {
    return 'Izbriši: $name';
  }

  @override
  String get searchHint => 'Upišite grad/pošt. Broj';

  @override
  String get noConnection => 'Nije povezano';

  @override
  String get close => 'Zatvori';

  @override
  String get done => 'Gotovo';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get menu => 'Izbornik';

  @override
  String get tools => 'Alati';

  @override
  String get lowAccuracy => 'Slaba preciznost lokacije';

  @override
  String get locationServicesOff => 'Lokacijske su usluge onemogućene';

  @override
  String get locationRationale =>
      'Aplikaciji Vrijeme potreban je pristup podacima o lokaciji uređaja da bi vam isporučila lokalnu prognozu';

  @override
  String get enableLocation => 'Uključi lokaciju';

  @override
  String get allow => 'Dopustite pristup';

  @override
  String get removeCurrentLocation => 'Ukloni trenutnu lokaciju';

  @override
  String temperatureLabel(Object temp) {
    return 'Trenutna temperatura: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Današnja najviša: $high, Današnja najniža: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Osjet hladnoće $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, izvor: ';
  }

  @override
  String get poweredByOpenMeteo => 'Meteorološki podaci: Open-Meteo';

  @override
  String get forecast => 'Prognoza';

  @override
  String get forecastHeading => 'Naslov Prognoza';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Najviša: $high. Najniža: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Najviša: $high. Najniža: $low. Mogućnost oborina: $pop posto';
  }

  @override
  String get details => 'Pojedinosti';

  @override
  String get feelsLike => 'Subjektivni osjećaj';

  @override
  String get humidity => 'Vlažnost';

  @override
  String get visibility => 'Vidljivost';

  @override
  String get uvIndex => 'Indeks UV-zračenja';

  @override
  String get airQuality => 'Kvaliteta zraka';

  @override
  String get uvLow => 'Nizak';

  @override
  String get uvModerate => 'Umjeren';

  @override
  String get uvHigh => 'Visok';

  @override
  String get uvVeryHigh => 'Vrlo visok';

  @override
  String get uvExtreme => 'Ekstremno visok';

  @override
  String get aqiGood => 'Dobra';

  @override
  String get aqiFair => 'Prihvatljiva';

  @override
  String get aqiModerate => 'Umjerena';

  @override
  String get aqiPoor => 'Loša';

  @override
  String get aqiVeryPoor => 'Vrlo loša';

  @override
  String get aqiExtremelyPoor => 'Iznimno loša';

  @override
  String todayForecast(Object text) {
    return 'Danas - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Noćas - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'najviša temperatura $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Najniža temperatura $temp';
  }

  @override
  String get summaryWindLight => 'Slab, promjenjiv vjetar.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vjetar iz smjera $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vjetar $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Vjerojatnost oborina $pop %.';
  }

  @override
  String get precipitation => 'Oborine';

  @override
  String get morning => 'Jutro';

  @override
  String get afternoon => 'Poslije podne';

  @override
  String get evening => 'Večer';

  @override
  String get night => 'Noć';

  @override
  String get precipNext2h => 'Oborine u sljedeća 2 sata:';

  @override
  String get windPressure => 'Vjetar & tlak zraka';

  @override
  String get wind => 'Vjetar';

  @override
  String get pressure => 'Barometar';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vjetar: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometar: $value $unit.';
  }

  @override
  String get sunMoon => 'Sunce & Mjesec';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Izlazak Sunca: $set. Zalazak Sunca: $rise';
  }

  @override
  String get moonPhase0 => 'Mlađak';

  @override
  String get moonPhase1 => 'Rastući srp';

  @override
  String get moonPhase2 => 'Prva četvrt';

  @override
  String get moonPhase3 => 'Rastući mjesec';

  @override
  String get moonPhase4 => 'Uštap';

  @override
  String get moonPhase5 => 'Opadajući mjesec';

  @override
  String get moonPhase6 => 'Zadnja četvrt';

  @override
  String get moonPhase7 => 'Opadajući srp';

  @override
  String get map => 'Karta';

  @override
  String get mapHeading => 'Naslov Karta';

  @override
  String get radar => 'Radarska';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Otvori kartu preko cijelog zaslona';

  @override
  String get radarScale => 'Ljestvica oborina od 1 do 12 milimetara na sat';

  @override
  String alertsTitle(Object place) {
    return 'Upozorenja – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Izvor: $source';
  }

  @override
  String get loadError =>
      'Nije moguće dohvatiti vrijeme.\nProvjerite internetsku vezu.';

  @override
  String get openPhotoPage => 'Otvori stranicu fotografije';

  @override
  String get openOpenMeteo => 'Otvori web-mjesto Open-Meteo';

  @override
  String get tempUnit => 'Jedinice';

  @override
  String get cellularLimits => 'Ograničenja za mobilnu mrežu';

  @override
  String get version => 'Inačica';

  @override
  String get dataWifiOnly =>
      'Samo Wi-Fi – ne koristi se mobilni podatkovni promet';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB na dan';
  }

  @override
  String get dataUnlimited => 'Neograničen mobilni podatkovni promet';

  @override
  String get cellularLimitsInfo =>
      'Ograničava preuzimanje pozadinskih fotografija putem mobilnih podataka.';

  @override
  String get credits =>
      'Meteorološki podaci: Open-Meteo.com (CC BY 4.0). Upozorenja: MeteoAlarm / NWS. Karte: © OpenStreetMap, radar: RainViewer, oblaci: EUMETSAT. Fotografije: Flickr, Openverse, Wikimedia Commons — prava pripadaju autorima.';

  @override
  String get showPhoto => 'Prikaži fotografiju';

  @override
  String get showBackground => 'Pokaži pozadinu';

  @override
  String get showHighLow => 'Prikaži maks./min. temperaturu';

  @override
  String get location => 'Lokacija';

  @override
  String get openAppAddPlace => 'Otvorite aplikaciju i dodajte mjesto.';

  @override
  String get createWidget => 'Izradi widget';

  @override
  String get noWidgets =>
      'Dodajte widget za vremensku prognozu na početni zaslon';

  @override
  String get widgetClock => 'Pogoda sa satom';

  @override
  String get widgetEmpty => 'Otvorite aplikaciju Pogoda';

  @override
  String get condSunny => 'Sunčano';

  @override
  String get condClear => 'Vedro';

  @override
  String get condMostlySunny => 'Pretežno sunčano';

  @override
  String get condMostlyClear => 'Pretežno vedro';

  @override
  String get condPartlyCloudy => 'Djelomično oblačno';

  @override
  String get condCloudy => 'Oblačno';

  @override
  String get condFog => 'Magla';

  @override
  String get condRime => 'Ledena magla';

  @override
  String get condLightDrizzle => 'Slaba rosulja';

  @override
  String get condDrizzle => 'Rominjanje';

  @override
  String get condDenseDrizzle => 'Gusta rosulja';

  @override
  String get condFreezingDrizzle => 'Ledeno rominjanje';

  @override
  String get condLightRain => 'Slaba kiša';

  @override
  String get condRain => 'Kiša';

  @override
  String get condHeavyRain => 'Jaka kiša';

  @override
  String get condFreezingRain => 'Ledena kiša';

  @override
  String get condLightSnow => 'Slab snijeg';

  @override
  String get condSnow => 'Snijeg';

  @override
  String get condHeavySnow => 'Obilan snijeg';

  @override
  String get condSnowGrains => 'Zrnati snijeg';

  @override
  String get condLightShowers => 'Mjestimični pljuskovi';

  @override
  String get condShowers => 'Pljuskovi';

  @override
  String get condViolentShowers => 'Jaki pljuskovi';

  @override
  String get condLightSnowShowers => 'Mjestimični snježni pljuskovi';

  @override
  String get condSnowShowers => 'Snježni pljuskovi';

  @override
  String get condThunder => 'Grmljavinske oluje';

  @override
  String get condThunderHail => 'Grmljavinsko nevrijeme s tučom';

  @override
  String get sumSunny => 'Sunčano';

  @override
  String get sumMostlySunny => 'Pretežno sunčano';

  @override
  String get sumMostlyClear => 'Pretežno vedro';

  @override
  String get sumPartlyCloudy => 'Djelomično oblačno';
}
