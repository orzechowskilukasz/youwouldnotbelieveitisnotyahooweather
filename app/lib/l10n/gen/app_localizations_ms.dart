// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get widgetSettings => 'Tetapan Widget';

  @override
  String get currentLocation => 'Lokasi Semasa';

  @override
  String get addCity => 'Tambah Bandar';

  @override
  String get editLocations => 'Sunting Lokasi';

  @override
  String get myLocations => 'Lokasi Saya';

  @override
  String get settings => 'Tetapan';

  @override
  String get noLocations => 'Tiada Lokasi Dipilih';

  @override
  String get on => 'Dayakan';

  @override
  String get off => 'Nyadayakan';

  @override
  String deleteLocation(Object name) {
    return 'Padam: $name';
  }

  @override
  String get searchHint => 'Masukkan Bandar/Poskod';

  @override
  String get noConnection => 'Tiada sambungan';

  @override
  String get close => 'Tutup';

  @override
  String get done => 'Selesai';

  @override
  String get retry => 'Cuba semula';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Alatan';

  @override
  String get lowAccuracy => 'Ketepatan lokasi rendah';

  @override
  String get locationServicesOff => 'Perkhidmatan lokasi dinyahdayakan';

  @override
  String get locationRationale =>
      'Cuaca perlu mengakses lokasi peranti anda untuk memberikan ramalan tempatan anda';

  @override
  String get enableLocation => 'Hidupkan Lokasi';

  @override
  String get allow => 'Benarkan Akses';

  @override
  String get removeCurrentLocation => 'Alih Keluar Lokasi Semasa';

  @override
  String temperatureLabel(Object temp) {
    return 'Suhu Semasa: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Tinggi Hari ini: $high, Rendah Hari ini: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Sejukan angin $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, sumber: ';
  }

  @override
  String get poweredByOpenMeteo => 'Data cuaca: Open-Meteo';

  @override
  String get forecast => 'Ramalan';

  @override
  String get forecastHeading => 'Tajuk Ramalan';

  @override
  String get fiveDays => '5h';

  @override
  String get tenDays => '10h';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Tinggi: $high. Rendah: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Tinggi: $high. Rendah: $low. Peluang hujan: $pop peratus';
  }

  @override
  String get details => 'Butir-butiran';

  @override
  String get feelsLike => 'Rasa macam';

  @override
  String get humidity => 'Kelembapan';

  @override
  String get visibility => 'Keterlihatan';

  @override
  String get uvIndex => 'Indeks UV';

  @override
  String get airQuality => 'Kualiti Udara';

  @override
  String get uvLow => 'Rendah';

  @override
  String get uvModerate => 'Sederhana';

  @override
  String get uvHigh => 'Tinggi';

  @override
  String get uvVeryHigh => 'Sangat Tinggi';

  @override
  String get uvExtreme => 'Amat Sangat';

  @override
  String get aqiGood => 'Baik';

  @override
  String get aqiFair => 'Sederhana baik';

  @override
  String get aqiModerate => 'Sederhana';

  @override
  String get aqiPoor => 'Buruk';

  @override
  String get aqiVeryPoor => 'Sangat buruk';

  @override
  String get aqiExtremelyPoor => 'Amat buruk';

  @override
  String todayForecast(Object text) {
    return 'Hari ini - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Malam ini - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'suhu tertinggi $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Suhu terendah $temp';
  }

  @override
  String get summaryWindLight => 'Angin lemah dan berubah-ubah.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Angin dari $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Angin $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Peluang hujan $pop%.';
  }

  @override
  String get precipitation => 'Pemendakan';

  @override
  String get morning => 'Pagi';

  @override
  String get afternoon => 'Petang';

  @override
  String get evening => 'Senja';

  @override
  String get night => 'Malam';

  @override
  String get precipNext2h => 'Hujan dalam 2 jam akan datang:';

  @override
  String get windPressure => 'Angin & Tekanan';

  @override
  String get wind => 'Angin';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Angin: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Matahari & Bulan';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Matahari terbit: $rise. Matahari terbenam: $set';
  }

  @override
  String get moonPhase0 => 'Anak bulan';

  @override
  String get moonPhase1 => 'Sabit muda';

  @override
  String get moonPhase2 => 'Suku pertama';

  @override
  String get moonPhase3 => 'Bulan cembung muda';

  @override
  String get moonPhase4 => 'Bulan purnama';

  @override
  String get moonPhase5 => 'Bulan cembung tua';

  @override
  String get moonPhase6 => 'Suku akhir';

  @override
  String get moonPhase7 => 'Sabit tua';

  @override
  String get map => 'Peta';

  @override
  String get mapHeading => 'Tajuk Peta';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Buka peta dalam skrin penuh';

  @override
  String get radarScale => 'Skala hujan dari 1 hingga 12 milimeter sejam';

  @override
  String alertsTitle(Object place) {
    return 'Amaran – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Sumber: $source';
  }

  @override
  String get loadError =>
      'Tidak dapat mendapatkan cuaca.\nSemak sambungan internet anda.';

  @override
  String get openPhotoPage => 'Buka halaman foto';

  @override
  String get openOpenMeteo => 'Buka laman web Open-Meteo';

  @override
  String get tempUnit => 'Unit';

  @override
  String get cellularLimits => 'Had Data Selular';

  @override
  String get version => 'Versi';

  @override
  String get dataWifiOnly => 'Wi-Fi sahaja - Tiada data selular';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB sehari';
  }

  @override
  String get dataUnlimited => 'Data selular tanpa had';

  @override
  String get cellularLimitsInfo =>
      'Mengehadkan muat turun foto latar melalui data mudah alih.';

  @override
  String get credits =>
      'Data cuaca: Open-Meteo.com (CC BY 4.0). Amaran: MeteoAlarm / NWS. Peta: © OpenStreetMap, radar: RainViewer, awan: EUMETSAT. Foto: Flickr, Openverse, Wikimedia Commons — hak milik pemiliknya.';

  @override
  String get showPhoto => 'Tunjukkan foto';

  @override
  String get showBackground => 'Tunjuk latar';

  @override
  String get showHighLow => 'Tunjuk suhu Maks/Min';

  @override
  String get location => 'Lokasi';

  @override
  String get openAppAddPlace => 'Buka apl dan tambah tempat.';

  @override
  String get createWidget => 'Wujudkan Widget';

  @override
  String get noWidgets => 'Tambah widget cuaca pada skrin utama anda';

  @override
  String get widgetClock => 'Pogoda dengan jam';

  @override
  String get widgetEmpty => 'Buka apl Pogoda';

  @override
  String get condSunny => 'Cerah';

  @override
  String get condClear => 'Langit cerah';

  @override
  String get condMostlySunny => 'Kebanyakan cerah';

  @override
  String get condMostlyClear => 'Kebanyakan langit cerah';

  @override
  String get condPartlyCloudy => 'Sebahagian Mendung';

  @override
  String get condCloudy => 'Mendung';

  @override
  String get condFog => 'Kabus';

  @override
  String get condRime => 'Kabus beku';

  @override
  String get condLightDrizzle => 'Gerimis ringan';

  @override
  String get condDrizzle => 'Gerimis';

  @override
  String get condDenseDrizzle => 'Gerimis lebat';

  @override
  String get condFreezingDrizzle => 'Gerimis Beku';

  @override
  String get condLightRain => 'Hujan ringan';

  @override
  String get condRain => 'Hujan';

  @override
  String get condHeavyRain => 'Hujan Lebat';

  @override
  String get condFreezingRain => 'Hujan membeku';

  @override
  String get condLightSnow => 'Salji ringan';

  @override
  String get condSnow => 'Salji';

  @override
  String get condHeavySnow => 'Salji Berat';

  @override
  String get condSnowGrains => 'Butiran salji';

  @override
  String get condLightShowers => 'Hujan bertaburan';

  @override
  String get condShowers => 'Hujan sekejap-sekejap';

  @override
  String get condViolentShowers => 'Hujan lebat mendadak';

  @override
  String get condLightSnowShowers => 'Hujan Salji Berpencar';

  @override
  String get condSnowShowers => 'Hujan salji';

  @override
  String get condThunder => 'Ribut Petir';

  @override
  String get condThunderHail => 'Ribut petir dengan hujan batu';

  @override
  String get sumSunny => 'Cerah';

  @override
  String get sumMostlySunny => 'Kebanyakan cerah';

  @override
  String get sumMostlyClear => 'Kebanyakan langit cerah';

  @override
  String get sumPartlyCloudy => 'Sebahagian Mendung';
}
