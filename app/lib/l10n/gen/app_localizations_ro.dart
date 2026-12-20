// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get widgetSettings => 'Setări widget';

  @override
  String get currentLocation => 'Locație actuală';

  @override
  String get addCity => 'Adăugare oraș';

  @override
  String get editLocations => 'Editare locații';

  @override
  String get myLocations => 'Locațiile mele';

  @override
  String get settings => 'Setări';

  @override
  String get noLocations => 'Nicio locație selectată';

  @override
  String get on => 'Activată';

  @override
  String get off => 'Dezactivată';

  @override
  String deleteLocation(Object name) {
    return 'Ștergere: $name';
  }

  @override
  String get searchHint => 'Introduceți orașul sau codul poștal';

  @override
  String get noConnection => 'Lipsă conexiune';

  @override
  String get close => 'Închidere';

  @override
  String get done => 'Finalizat';

  @override
  String get retry => 'Încercați din nou';

  @override
  String get menu => 'Meniu';

  @override
  String get tools => 'Instrumente';

  @override
  String get lowAccuracy => 'Precizie redusă a locației';

  @override
  String get locationServicesOff => 'Serviciile de localizare sunt dezactivate';

  @override
  String get locationRationale =>
      'Aplicația Vreme trebuie să acceseze locația dispozitivului dvs. pentru a vă oferi prognoza locală';

  @override
  String get enableLocation => 'Activare locație';

  @override
  String get allow => 'Permitere acces';

  @override
  String get removeCurrentLocation => 'Eliminare locație curentă';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura actuală: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Maxima zilei: $high, Minima zilei: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Indice de răcire $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, sursa: ';
  }

  @override
  String get poweredByOpenMeteo => 'Date meteo: Open-Meteo';

  @override
  String get forecast => 'Prognoză';

  @override
  String get forecastHeading => 'Antet prognoză';

  @override
  String get fiveDays => '5z';

  @override
  String get tenDays => '10z';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Maximă: $high. Minimă: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Maximă: $high. Minimă: $low. Șanse de precipitații: $pop la sută';
  }

  @override
  String get details => 'Detalii';

  @override
  String get feelsLike => 'Pare să fie';

  @override
  String get humidity => 'Umiditate';

  @override
  String get visibility => 'Vizibilitate';

  @override
  String get uvIndex => 'Indice UV';

  @override
  String get airQuality => 'Calitatea aerului';

  @override
  String get uvLow => 'Scăzut';

  @override
  String get uvModerate => 'Moderat';

  @override
  String get uvHigh => 'Ridicat';

  @override
  String get uvVeryHigh => 'Foarte ridicat';

  @override
  String get uvExtreme => 'Extrem';

  @override
  String get aqiGood => 'Bună';

  @override
  String get aqiFair => 'Acceptabilă';

  @override
  String get aqiModerate => 'Moderată';

  @override
  String get aqiPoor => 'Slabă';

  @override
  String get aqiVeryPoor => 'Foarte slabă';

  @override
  String get aqiExtremelyPoor => 'Extrem de slabă';

  @override
  String todayForecast(Object text) {
    return 'Astăzi - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'La noapte - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'maxima $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Minima $temp';
  }

  @override
  String get summaryWindLight => 'Vânt slab, variabil.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vânt dinspre $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vânt $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilitate de precipitații $pop%.';
  }

  @override
  String get precipitation => 'Precipitații';

  @override
  String get morning => 'Dimineața';

  @override
  String get afternoon => 'După-amiaza';

  @override
  String get evening => 'Seara';

  @override
  String get night => 'Noaptea';

  @override
  String get precipNext2h => 'Precipitații în următoarele 2 ore:';

  @override
  String get windPressure => 'Viteza și presiunea';

  @override
  String get wind => 'Vânt';

  @override
  String get pressure => 'Barometru';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vânt: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometru: $value $unit.';
  }

  @override
  String get sunMoon => 'Soarele şi luna';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Răsărit: $rise. Apus: $set';
  }

  @override
  String get moonPhase0 => 'Lună nouă';

  @override
  String get moonPhase1 => 'Semilună în creştere';

  @override
  String get moonPhase2 => 'Primul pătrar';

  @override
  String get moonPhase3 => 'Convexă în creştere';

  @override
  String get moonPhase4 => 'Lună plină';

  @override
  String get moonPhase5 => 'Convexă în descreştere';

  @override
  String get moonPhase6 => 'Al treilea pătrar';

  @override
  String get moonPhase7 => 'Semilună în descreştere';

  @override
  String get map => 'Hartă';

  @override
  String get mapHeading => 'Antet hartă';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Deschide harta pe tot ecranul';

  @override
  String get radarScale =>
      'Scara precipitațiilor de la 1 la 12 milimetri pe oră';

  @override
  String alertsTitle(Object place) {
    return 'Alerte – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Sursa: $source';
  }

  @override
  String get loadError =>
      'Vremea nu poate fi obținută.\nVerificați conexiunea la internet.';

  @override
  String get openPhotoPage => 'Deschide pagina fotografiei';

  @override
  String get openOpenMeteo => 'Deschide site-ul Open-Meteo';

  @override
  String get tempUnit => 'Unități';

  @override
  String get cellularLimits => 'Limită date celular';

  @override
  String get version => 'Versiune';

  @override
  String get dataWifiOnly =>
      'Numai Wi-Fi - fără transmisii de date de pe mobil';

  @override
  String dataPerDay(Object mb) {
    return '$mb (de) MB pe zi';
  }

  @override
  String get dataUnlimited => 'Transmisii nelimitate de date de pe mobil';

  @override
  String get cellularLimitsInfo =>
      'Limitează descărcarea fotografiilor de fundal prin date mobile.';

  @override
  String get credits =>
      'Date meteo: Open-Meteo.com (CC BY 4.0). Avertizări: MeteoAlarm / NWS. Hărți: © OpenStreetMap, radar: RainViewer, nori: EUMETSAT. Fotografii: Flickr, Openverse, Wikimedia Commons — drepturile aparțin autorilor.';

  @override
  String get showPhoto => 'Afișează fotografia';

  @override
  String get showBackground => 'Afișare fundal';

  @override
  String get showHighLow => 'Afișare temperatură max/min';

  @override
  String get location => 'Locație';

  @override
  String get openAppAddPlace => 'Deschideți aplicația și adăugați un loc.';

  @override
  String get createWidget => 'Creare widget';

  @override
  String get noWidgets => 'Adăugați un widget meteo pe ecranul principal';

  @override
  String get widgetClock => 'Pogoda cu ceas';

  @override
  String get widgetEmpty => 'Deschideți aplicația Pogoda';

  @override
  String get condSunny => 'Însorit';

  @override
  String get condClear => 'Senin';

  @override
  String get condMostlySunny => 'Predominant însorit';

  @override
  String get condMostlyClear => 'Predominant senin';

  @override
  String get condPartlyCloudy => 'Parțial noros';

  @override
  String get condCloudy => 'Înnorat';

  @override
  String get condFog => 'Ceață';

  @override
  String get condRime => 'Ceață care depune chiciură';

  @override
  String get condLightDrizzle => 'Burniță slabă';

  @override
  String get condDrizzle => 'Burniță';

  @override
  String get condDenseDrizzle => 'Burniță densă';

  @override
  String get condFreezingDrizzle => 'Burniță și chiciură';

  @override
  String get condLightRain => 'Ploaie slabă';

  @override
  String get condRain => 'Ploaie';

  @override
  String get condHeavyRain => 'Ploi abundente';

  @override
  String get condFreezingRain => 'Ploaie înghețată';

  @override
  String get condLightSnow => 'Ninsoare slabă';

  @override
  String get condSnow => 'Ninsoare';

  @override
  String get condHeavySnow => 'Ninsori abundente';

  @override
  String get condSnowGrains => 'Grăunțe de zăpadă';

  @override
  String get condLightShowers => 'Averse răzlețe';

  @override
  String get condShowers => 'Averse';

  @override
  String get condViolentShowers => 'Averse violente';

  @override
  String get condLightSnowShowers => 'Averse de ninsoare răzlețe';

  @override
  String get condSnowShowers => 'Averse de zăpadă';

  @override
  String get condThunder => 'Furtuni cu descărcări electrice';

  @override
  String get condThunderHail => 'Furtună cu grindină';

  @override
  String get sumSunny => 'Însorit';

  @override
  String get sumMostlySunny => 'Predominant însorit';

  @override
  String get sumMostlyClear => 'Predominant senin';

  @override
  String get sumPartlyCloudy => 'Parțial noros';
}
