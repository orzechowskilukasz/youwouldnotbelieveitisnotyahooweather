// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get widgetSettings => 'Widgetin määritykset';

  @override
  String get currentLocation => 'Nykyinen sijainti';

  @override
  String get addCity => 'Lisää kaupunki';

  @override
  String get editLocations => 'Muokkaa sijainteja';

  @override
  String get myLocations => 'Omat sijainnit';

  @override
  String get settings => 'Asetukset';

  @override
  String get noLocations => 'Ei valittuja sijainteja';

  @override
  String get on => 'Päällä';

  @override
  String get off => 'Pois päältä';

  @override
  String deleteLocation(Object name) {
    return 'Poista: $name';
  }

  @override
  String get searchHint => 'Paikkakunta tai postinro';

  @override
  String get noConnection => 'Ei yhteyttä';

  @override
  String get close => 'Sulje';

  @override
  String get done => 'Valmis';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get menu => 'Valikko';

  @override
  String get tools => 'Työkalut';

  @override
  String get lowAccuracy => 'Alhainen sijainnin tarkkuus';

  @override
  String get locationServicesOff => 'Paikannuspalvelut eivät ole käytössä';

  @override
  String get locationRationale =>
      'Sää tarvitsee käyttöoikeudet laitteesi sijaintiin, jotta saat paikallisen ennusteen';

  @override
  String get enableLocation => 'Ota sijainti käyttöön';

  @override
  String get allow => 'Anna käyttöoikeudet';

  @override
  String get removeCurrentLocation => 'Poista nykyinen sijainti';

  @override
  String temperatureLabel(Object temp) {
    return 'Lämpötila tällä hetkellä: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Päivän ylin: $high, Päivän alin: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Tuntuu kuin $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, lähde: ';
  }

  @override
  String get poweredByOpenMeteo => 'Säätiedot: Open-Meteo';

  @override
  String get forecast => 'Ennuste';

  @override
  String get forecastHeading => 'Ennusteen otsikko';

  @override
  String get fiveDays => '5pv';

  @override
  String get tenDays => '10pv';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day, $condition, ylin $high, alin: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day, $condition, ylin $high, alin: $low, sateen mahdollisuus: $pop prosenttia';
  }

  @override
  String get details => 'Tiedot';

  @override
  String get feelsLike => 'Tuntuu samalta kuin';

  @override
  String get humidity => 'Kosteus';

  @override
  String get visibility => 'Näkyvyys';

  @override
  String get uvIndex => 'UV-indeksi';

  @override
  String get airQuality => 'Ilmanlaatu';

  @override
  String get uvLow => 'Alhainen';

  @override
  String get uvModerate => 'Keskitaso';

  @override
  String get uvHigh => 'Korkea';

  @override
  String get uvVeryHigh => 'Erittäin korkea';

  @override
  String get uvExtreme => 'Äärimmäinen';

  @override
  String get aqiGood => 'Hyvä';

  @override
  String get aqiFair => 'Tyydyttävä';

  @override
  String get aqiModerate => 'Kohtalainen';

  @override
  String get aqiPoor => 'Huono';

  @override
  String get aqiVeryPoor => 'Erittäin huono';

  @override
  String get aqiExtremelyPoor => 'Äärimmäisen huono';

  @override
  String todayForecast(Object text) {
    return 'Tänään: $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Tänä iltana: $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'ylin lämpötila $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Alin lämpötila $temp';
  }

  @override
  String get summaryWindLight => 'Heikkoa, vaihtelevaa tuulta.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Tuulta suunnasta $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Tuulta $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Sateen todennäköisyys $pop %.';
  }

  @override
  String get precipitation => 'Sade';

  @override
  String get morning => 'Aamu';

  @override
  String get afternoon => 'Iltapäivä';

  @override
  String get evening => 'Ilta';

  @override
  String get night => 'Yö';

  @override
  String get precipNext2h => 'Sade seuraavan 2 tunnin aikana:';

  @override
  String get windPressure => 'Tuuli ja ilmanpaine';

  @override
  String get wind => 'Tuuli';

  @override
  String get pressure => 'Ilmapuntari';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Tuuli: $speed $unit $dir';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Ilmapuntari: $value $unit';
  }

  @override
  String get sunMoon => 'Aurinko ja kuu';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Auringonnousu: $rise, auringonlasku: $set';
  }

  @override
  String get moonPhase0 => 'Uusikuu';

  @override
  String get moonPhase1 => 'Kasvava sirppi';

  @override
  String get moonPhase2 => 'Ensimmäinen neljännes';

  @override
  String get moonPhase3 => 'Kasvava kuu';

  @override
  String get moonPhase4 => 'Täysikuu';

  @override
  String get moonPhase5 => 'Vähenevä kuu';

  @override
  String get moonPhase6 => 'Viimeinen neljännes';

  @override
  String get moonPhase7 => 'Vähenevä sirppi';

  @override
  String get map => 'Kartta';

  @override
  String get mapHeading => 'Karttaotsikko';

  @override
  String get radar => 'Tutka';

  @override
  String get satellite => 'Satelliitti';

  @override
  String get openFullMap => 'Avaa kartta koko näytölle';

  @override
  String get radarScale => 'Sadeasteikko 1–12 millimetriä tunnissa';

  @override
  String alertsTitle(Object place) {
    return 'Hälytykset – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Lähde: $source';
  }

  @override
  String get loadError => 'Säätä ei voi hakea.\nTarkista internetyhteys.';

  @override
  String get openPhotoPage => 'Avaa kuvan sivu';

  @override
  String get openOpenMeteo => 'Avaa Open-Meteon verkkosivusto';

  @override
  String get tempUnit => 'Yksiköt';

  @override
  String get cellularLimits => 'Matkapuhelintietojen rajoitukset';

  @override
  String get version => 'Versio';

  @override
  String get dataWifiOnly => 'Vain WiFi – Ei mobiilidataa';

  @override
  String dataPerDay(Object mb) {
    return '$mb Mt päivässä';
  }

  @override
  String get dataUnlimited => 'Rajoittamaton mobiilidata';

  @override
  String get cellularLimitsInfo =>
      'Rajoittaa taustakuvien lataamista mobiiliverkossa.';

  @override
  String get credits =>
      'Säätiedot: Open-Meteo.com (CC BY 4.0). Varoitukset: MeteoAlarm / NWS. Kartat: © OpenStreetMap, tutka: RainViewer, pilvet: EUMETSAT. Kuvat: Flickr, Openverse, Wikimedia Commons — oikeudet kuuluvat tekijöille.';

  @override
  String get showPhoto => 'Näytä kuva';

  @override
  String get showBackground => 'Näytä tausta';

  @override
  String get showHighLow => 'Näytä korkein/alhaisin lämpötila';

  @override
  String get location => 'Paikka';

  @override
  String get openAppAddPlace => 'Avaa sovellus ja lisää paikka.';

  @override
  String get createWidget => 'Luo widget';

  @override
  String get noWidgets => 'Lisää sääwidget aloitusnäyttöösi';

  @override
  String get widgetClock => 'Pogoda ja kello';

  @override
  String get widgetEmpty => 'Avaa Pogoda-sovellus';

  @override
  String get condSunny => 'Aurinkoista';

  @override
  String get condClear => 'Pilvetöntä';

  @override
  String get condMostlySunny => 'Enimmäkseen aurinkoista';

  @override
  String get condMostlyClear => 'Enimmäkseen selkeää';

  @override
  String get condPartlyCloudy => 'Puolipilvistä';

  @override
  String get condCloudy => 'Pilvistä';

  @override
  String get condFog => 'Sumua';

  @override
  String get condRime => 'Jäätävä sumu';

  @override
  String get condLightDrizzle => 'Heikkoa tihkua';

  @override
  String get condDrizzle => 'Tihkusadetta';

  @override
  String get condDenseDrizzle => 'Tiheää tihkua';

  @override
  String get condFreezingDrizzle => 'Jäätävää tihkua';

  @override
  String get condLightRain => 'Heikkoa sadetta';

  @override
  String get condRain => 'Sadetta';

  @override
  String get condHeavyRain => 'Voimakasta sadetta';

  @override
  String get condFreezingRain => 'Jäätävää sadetta';

  @override
  String get condLightSnow => 'Heikkoa lumisadetta';

  @override
  String get condSnow => 'Lumisadetta';

  @override
  String get condHeavySnow => 'Voimakasta lumisadetta';

  @override
  String get condSnowGrains => 'Lumijyväsiä';

  @override
  String get condLightShowers => 'Yksittäisiä sadekuuroja';

  @override
  String get condShowers => 'Sadekuuroja';

  @override
  String get condViolentShowers => 'Rajuja sadekuuroja';

  @override
  String get condLightSnowShowers => 'Yksittäisiä lumikuuroja';

  @override
  String get condSnowShowers => 'Lumikuuroja';

  @override
  String get condThunder => 'Ukkosmyrskyjä';

  @override
  String get condThunderHail => 'Ukkosta ja raekuuroja';

  @override
  String get sumSunny => 'Aurinkoista';

  @override
  String get sumMostlySunny => 'Enimmäkseen aurinkoista';

  @override
  String get sumMostlyClear => 'Enimmäkseen selkeää';

  @override
  String get sumPartlyCloudy => 'Puolipilvistä';
}
