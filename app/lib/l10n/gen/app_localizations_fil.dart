// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get widgetSettings => 'Mga Setting ng Widget';

  @override
  String get currentLocation => 'Kasalukuyang Lokasyon';

  @override
  String get addCity => 'Magdagdag ng Lungsod';

  @override
  String get editLocations => 'I-edit ang Mga Lokasyon';

  @override
  String get myLocations => 'Ang Aking Mga Lokasyon';

  @override
  String get settings => 'Mga setting';

  @override
  String get noLocations => 'Walang Mga Napiling Lokasyon';

  @override
  String get on => 'Naka-on';

  @override
  String get off => 'Naka-off';

  @override
  String deleteLocation(Object name) {
    return 'Burahin: $name';
  }

  @override
  String get searchHint => 'Ilagay ang Lungsod/ZIP code';

  @override
  String get noConnection => 'Walang koneksyon';

  @override
  String get close => 'Isara';

  @override
  String get done => 'Tapos';

  @override
  String get retry => 'Subukan muli';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Mga Tool';

  @override
  String get lowAccuracy => 'Mababang katumpakan ng lokasyon';

  @override
  String get locationServicesOff =>
      'Naka-disable ang mga serbisyo para sa lokasyon';

  @override
  String get locationRationale =>
      'Ang panahon ay kailangan i-access ang iyong lokasyon ng device upang maibigay ang balita tungkol sa panahon';

  @override
  String get enableLocation => 'I-on ang Lokasyon';

  @override
  String get allow => 'Payagan ang pag-access';

  @override
  String get removeCurrentLocation => 'Alisin ang Kasalukuyang Lokasyon';

  @override
  String temperatureLabel(Object temp) {
    return 'Kasalukuyang Temperatura: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Pinakamataas Ngayong Araw: $high, Pinakamababa Ngayong Araw: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Windchill $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, pinagmulan: ';
  }

  @override
  String get poweredByOpenMeteo => 'Data ng panahon: Open-Meteo';

  @override
  String get forecast => 'Pagtataya';

  @override
  String get forecastHeading => 'Heading ng Forecast';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Mataas: $high. Mababa: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Mataas: $high. Mababa: $low. Tsansa ng Pag-ulan: $pop porsyento';
  }

  @override
  String get details => 'Detalye';

  @override
  String get feelsLike => 'Parang';

  @override
  String get humidity => 'Humidity';

  @override
  String get visibility => 'Pagpapakita';

  @override
  String get uvIndex => 'UV Indise';

  @override
  String get airQuality => 'Kalidad ng Hangin';

  @override
  String get uvLow => 'Mababa';

  @override
  String get uvModerate => 'Katamtaman';

  @override
  String get uvHigh => 'Mataas';

  @override
  String get uvVeryHigh => 'Napakataas';

  @override
  String get uvExtreme => 'Malala';

  @override
  String get aqiGood => 'Mabuti';

  @override
  String get aqiFair => 'Katamtamang mabuti';

  @override
  String get aqiModerate => 'Katamtaman';

  @override
  String get aqiPoor => 'Mahina';

  @override
  String get aqiVeryPoor => 'Napakahina';

  @override
  String get aqiExtremelyPoor => 'Lubhang mahina';

  @override
  String todayForecast(Object text) {
    return 'Ngayon - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Mamayang Gabi - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'pinakamataas na $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Pinakamababang $temp';
  }

  @override
  String get summaryWindLight => 'Mahina at pabagu-bagong hangin.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Hangin mula sa $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Hangin $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Tsansa ng ulan $pop%.';
  }

  @override
  String get precipitation => 'Pag-ulan';

  @override
  String get morning => 'Umaga';

  @override
  String get afternoon => 'Hapon';

  @override
  String get evening => 'Dapit-hapon';

  @override
  String get night => 'Gabi';

  @override
  String get precipNext2h => 'Ulan sa susunod na 2 oras:';

  @override
  String get windPressure => 'Hangin at Presyon';

  @override
  String get wind => 'Hangin';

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
  String get sunMoon => 'Araw at Buwan';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Pagsikat ng araw: $rise. Paglubog Ng Araw: $set';
  }

  @override
  String get moonPhase0 => 'Bagong buwan';

  @override
  String get moonPhase1 => 'Lumalaking gasuklay';

  @override
  String get moonPhase2 => 'Unang kwarter';

  @override
  String get moonPhase3 => 'Lumalaking kabilugan';

  @override
  String get moonPhase4 => 'Kabilugan ng buwan';

  @override
  String get moonPhase5 => 'Lumiliit na kabilugan';

  @override
  String get moonPhase6 => 'Huling kwarter';

  @override
  String get moonPhase7 => 'Lumiliit na gasuklay';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Map Heading';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Buntabay';

  @override
  String get openFullMap => 'Buksan ang mapa sa full screen';

  @override
  String get radarScale =>
      'Sukat ng ulan mula 1 hanggang 12 milimetro bawat oras';

  @override
  String alertsTitle(Object place) {
    return 'Mga alerto – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Pinagmulan: $source';
  }

  @override
  String get loadError =>
      'Hindi makuha ang lagay ng panahon.\nTingnan ang iyong koneksyon sa internet.';

  @override
  String get openPhotoPage => 'Buksan ang pahina ng larawan';

  @override
  String get openOpenMeteo => 'Buksan ang website ng Open-Meteo';

  @override
  String get tempUnit => 'Mga Unit';

  @override
  String get cellularLimits => 'Limitasyon ng Cellular na Data';

  @override
  String get version => 'Bersyon';

  @override
  String get dataWifiOnly => 'Wi-Fi lamang - Walang cellular data';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB bawat araw';
  }

  @override
  String get dataUnlimited => 'Unlimited cellular data';

  @override
  String get cellularLimitsInfo =>
      'Nililimitahan ang pag-download ng mga larawan sa background gamit ang mobile data.';

  @override
  String get credits =>
      'Data ng panahon: Open-Meteo.com (CC BY 4.0). Mga babala: MeteoAlarm / NWS. Mga mapa: © OpenStreetMap, radar: RainViewer, ulap: EUMETSAT. Mga larawan: Flickr, Openverse, Wikimedia Commons — ang mga karapatan ay sa mga may-akda.';

  @override
  String get showPhoto => 'Ipakita ang larawan';

  @override
  String get showBackground => 'Ipakita ang background';

  @override
  String get showHighLow => 'Ipakita ang Max/Min na temperatura';

  @override
  String get location => 'Lokasyon';

  @override
  String get openAppAddPlace => 'Buksan ang app at magdagdag ng lugar.';

  @override
  String get createWidget => 'Lumikha ng Widget';

  @override
  String get noWidgets => 'Magdagdag ng widget ng panahon sa iyong home screen';

  @override
  String get widgetClock => 'Pogoda na may orasan';

  @override
  String get widgetEmpty => 'Buksan ang Pogoda app';

  @override
  String get condSunny => 'Maaraw';

  @override
  String get condClear => 'Maaliwalas';

  @override
  String get condMostlySunny => 'Kalakhang Maaraw';

  @override
  String get condMostlyClear => 'Kalakhang Maaliwalas';

  @override
  String get condPartlyCloudy => 'Bahagyang Maulap';

  @override
  String get condCloudy => 'Maulap';

  @override
  String get condFog => 'Hamog';

  @override
  String get condRime => 'Nagyeyelong hamog';

  @override
  String get condLightDrizzle => 'Mahinang ambon';

  @override
  String get condDrizzle => 'Ambon';

  @override
  String get condDenseDrizzle => 'Makapal na ambon';

  @override
  String get condFreezingDrizzle => 'Malamig na ambon';

  @override
  String get condLightRain => 'Mahinang ulan';

  @override
  String get condRain => 'Ulan';

  @override
  String get condHeavyRain => 'Malakas na buhos ng ulan';

  @override
  String get condFreezingRain => 'Malamig na ulan';

  @override
  String get condLightSnow => 'Mahinang niyebe';

  @override
  String get condSnow => 'Niyebe';

  @override
  String get condHeavySnow => 'Malakas na pagulan ng niyebe';

  @override
  String get condSnowGrains => 'Butil ng niyebe';

  @override
  String get condLightShowers => 'Kalat na ulan';

  @override
  String get condShowers => 'Mga Ambon';

  @override
  String get condViolentShowers => 'Malalakas na buhos ng ulan';

  @override
  String get condLightSnowShowers => 'Kalat na pagulan ng niyebe';

  @override
  String get condSnowShowers => 'Pagulan ng niyebe';

  @override
  String get condThunder => 'Ulang may kasamang Kulog at Kidlat';

  @override
  String get condThunderHail => 'Bagyo na may yelo';

  @override
  String get sumSunny => 'Maaraw';

  @override
  String get sumMostlySunny => 'Kalakhang Maaraw';

  @override
  String get sumMostlyClear => 'Kalakhang Maaliwalas';

  @override
  String get sumPartlyCloudy => 'Bahagyang Maulap';
}
