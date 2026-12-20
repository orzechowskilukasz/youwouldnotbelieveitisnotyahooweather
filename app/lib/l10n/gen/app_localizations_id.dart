// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get widgetSettings => 'Pengaturan Widget';

  @override
  String get currentLocation => 'Lokasi Saat Ini';

  @override
  String get addCity => 'Tambah Kota';

  @override
  String get editLocations => 'Edit Lokasi';

  @override
  String get myLocations => 'Lokasi Saya';

  @override
  String get settings => 'Pengaturan';

  @override
  String get noLocations => 'Tidak Ada Lokasi Dipilih';

  @override
  String get on => 'Aktif';

  @override
  String get off => 'Tidak Aktif';

  @override
  String deleteLocation(Object name) {
    return 'Hapus: $name';
  }

  @override
  String get searchHint => 'Masukkan Kota atau Kode pos';

  @override
  String get noConnection => 'Tak ada koneksi';

  @override
  String get close => 'Tutup';

  @override
  String get done => 'Selesai';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Alat';

  @override
  String get lowAccuracy => 'Akurasi lokasi rendah';

  @override
  String get locationServicesOff => 'Layanan lokasi dinonaktifkan';

  @override
  String get locationRationale =>
      'Cuaca perlu mengakses lokasi perangkat Anda untuk memberikan prakiraan lokal';

  @override
  String get enableLocation => 'Aktifkan Lokasi';

  @override
  String get allow => 'Izinkan Akses';

  @override
  String get removeCurrentLocation => 'Hapus Lokasi Saat Ini';

  @override
  String temperatureLabel(Object temp) {
    return 'Suhu Saat Ini: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Suhu Tinggi Hari Ini: $high, Suhu Rendah Hari Ini: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Kesejukan angin $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, sumber: ';
  }

  @override
  String get poweredByOpenMeteo => 'Data cuaca: Open-Meteo';

  @override
  String get forecast => 'Prakiraan';

  @override
  String get forecastHeading => 'Judul Prakiraan';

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
    return '$day. $condition. Tinggi: $high. Rendah: $low. Peluang hujan: $pop persen';
  }

  @override
  String get details => 'Rincian';

  @override
  String get feelsLike => 'Terasa seperti';

  @override
  String get humidity => 'Kelembapan';

  @override
  String get visibility => 'Jarak pandang';

  @override
  String get uvIndex => 'Indeks UV';

  @override
  String get airQuality => 'Kualitas Udara';

  @override
  String get uvLow => 'Rendah';

  @override
  String get uvModerate => 'Sedang';

  @override
  String get uvHigh => 'Tinggi';

  @override
  String get uvVeryHigh => 'Sangat Tinggi';

  @override
  String get uvExtreme => 'Ekstrem';

  @override
  String get aqiGood => 'Baik';

  @override
  String get aqiFair => 'Cukup baik';

  @override
  String get aqiModerate => 'Sedang';

  @override
  String get aqiPoor => 'Buruk';

  @override
  String get aqiVeryPoor => 'Sangat buruk';

  @override
  String get aqiExtremelyPoor => 'Sangat berbahaya';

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
    return 'Peluang presipitasi $pop%.';
  }

  @override
  String get precipitation => 'Curah Hujan';

  @override
  String get morning => 'Pagi';

  @override
  String get afternoon => 'Sore';

  @override
  String get evening => 'Petang';

  @override
  String get night => 'Malam';

  @override
  String get precipNext2h => 'Presipitasi dalam 2 jam ke depan:';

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
    return 'Matahari terbit: $rise. Matahari tenggelam: $set';
  }

  @override
  String get moonPhase0 => 'Bulan baru';

  @override
  String get moonPhase1 => 'Sabit awal';

  @override
  String get moonPhase2 => 'Kuartal pertama';

  @override
  String get moonPhase3 => 'Cembung awal';

  @override
  String get moonPhase4 => 'Bulan purnama';

  @override
  String get moonPhase5 => 'Cembung akhir';

  @override
  String get moonPhase6 => 'Kuartal terakhir';

  @override
  String get moonPhase7 => 'Sabit akhir';

  @override
  String get map => 'Peta';

  @override
  String get mapHeading => 'Judul Peta';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelit';

  @override
  String get openFullMap => 'Buka peta dalam layar penuh';

  @override
  String get radarScale => 'Skala presipitasi 1 hingga 12 milimeter per jam';

  @override
  String alertsTitle(Object place) {
    return 'Peringatan – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Sumber: $source';
  }

  @override
  String get loadError =>
      'Tidak dapat memuat cuaca.\nPeriksa koneksi internet Anda.';

  @override
  String get openPhotoPage => 'Buka halaman foto';

  @override
  String get openOpenMeteo => 'Buka situs Open-Meteo';

  @override
  String get tempUnit => 'Unit';

  @override
  String get cellularLimits => 'Batas Data Seluler';

  @override
  String get version => 'Versi';

  @override
  String get dataWifiOnly => 'Hanya Wi-Fi - Tidak ada data seluler';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB per hari';
  }

  @override
  String get dataUnlimited => 'Data seluler tidak terbatas';

  @override
  String get cellularLimitsInfo =>
      'Membatasi pengunduhan foto latar melalui data seluler.';

  @override
  String get credits =>
      'Data cuaca: Open-Meteo.com (CC BY 4.0). Peringatan: MeteoAlarm / NWS. Peta: © OpenStreetMap, radar: RainViewer, awan: EUMETSAT. Foto: Flickr, Openverse, Wikimedia Commons — hak cipta milik pembuatnya.';

  @override
  String get showPhoto => 'Tampilkan foto';

  @override
  String get showBackground => 'Tampilkan latar belakang';

  @override
  String get showHighLow => 'Tampilkan suhu Maks/Min';

  @override
  String get location => 'Lokasi';

  @override
  String get openAppAddPlace => 'Buka aplikasi dan tambahkan tempat.';

  @override
  String get createWidget => 'Buat Widget';

  @override
  String get noWidgets => 'Tambah widget cuaca pada layar awal Anda';

  @override
  String get widgetClock => 'Pogoda dengan jam';

  @override
  String get widgetEmpty => 'Buka aplikasi Pogoda';

  @override
  String get condSunny => 'Cerah';

  @override
  String get condClear => 'Terang';

  @override
  String get condMostlySunny => 'Sebagian Besar Cerah';

  @override
  String get condMostlyClear => 'Sebagian Besar Terang';

  @override
  String get condPartlyCloudy => 'Berawan Sebagian';

  @override
  String get condCloudy => 'Berawan';

  @override
  String get condFog => 'Kabut';

  @override
  String get condRime => 'Kabut beku';

  @override
  String get condLightDrizzle => 'Gerimis ringan';

  @override
  String get condDrizzle => 'Gerimis';

  @override
  String get condDenseDrizzle => 'Gerimis lebat';

  @override
  String get condFreezingDrizzle => 'Gerimis beku';

  @override
  String get condLightRain => 'Hujan ringan';

  @override
  String get condRain => 'Hujan';

  @override
  String get condHeavyRain => 'Hujan Lebat';

  @override
  String get condFreezingRain => 'Hujan beku';

  @override
  String get condLightSnow => 'Salju ringan';

  @override
  String get condSnow => 'Salju';

  @override
  String get condHeavySnow => 'Salju Lebat';

  @override
  String get condSnowGrains => 'Butiran salju';

  @override
  String get condLightShowers => 'Hujan Lebat Tidak Merata';

  @override
  String get condShowers => 'Hujan lebat';

  @override
  String get condViolentShowers => 'Hujan deras';

  @override
  String get condLightSnowShowers => 'Salju Lebat Tidak Merata';

  @override
  String get condSnowShowers => 'Hujan Salju';

  @override
  String get condThunder => 'Badai Guntur Besar';

  @override
  String get condThunderHail => 'Badai petir disertai hujan es';

  @override
  String get sumSunny => 'Cerah';

  @override
  String get sumMostlySunny => 'Sebagian Besar Cerah';

  @override
  String get sumMostlyClear => 'Sebagian Besar Terang';

  @override
  String get sumPartlyCloudy => 'Berawan Sebagian';
}
