// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get widgetSettings => 'Widget Ayarları';

  @override
  String get currentLocation => 'Geçerli Konum';

  @override
  String get addCity => 'Şehir Ekle';

  @override
  String get editLocations => 'Yerleri düzenle';

  @override
  String get myLocations => 'Yerlerim';

  @override
  String get settings => 'Ayarlar';

  @override
  String get noLocations => 'Hiçbir Yer Seçilmedi';

  @override
  String get on => 'Açık';

  @override
  String get off => 'Kapalı';

  @override
  String deleteLocation(Object name) {
    return 'Sil: $name';
  }

  @override
  String get searchHint => 'Şehir/Posta Kodu Girin';

  @override
  String get noConnection => 'Bağlantı yok';

  @override
  String get close => 'Kapat';

  @override
  String get done => 'Bitti';

  @override
  String get retry => 'Yeniden Dene';

  @override
  String get menu => 'Menü';

  @override
  String get tools => 'Araçlar';

  @override
  String get lowAccuracy => 'Düşük konum doğruluğu';

  @override
  String get locationServicesOff => 'Konum hizmetleri devre dışı bırakıldı';

  @override
  String get locationRationale =>
      'Yerel hava tahmininizi vermek için Weather’ın cihazınızın konumuna erişmesi gerekmektedir';

  @override
  String get enableLocation => 'Konumu Aç';

  @override
  String get allow => 'Erişime İzin Ver';

  @override
  String get removeCurrentLocation => 'Mevcut Konumu Kaldır';

  @override
  String temperatureLabel(Object temp) {
    return 'Mevcut Sıcaklık: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Bugünün En Yüksek: $high, Bugünün En Düşük: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Rüzgar soğukluğu $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, kaynak: ';
  }

  @override
  String get poweredByOpenMeteo => 'Hava durumu verileri: Open-Meteo';

  @override
  String get forecast => 'Hava Tahmini';

  @override
  String get forecastHeading => 'Hava Tahmini Başlığı';

  @override
  String get fiveDays => '5g';

  @override
  String get tenDays => '10g';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Yüksek: $high. Düşük: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Yüksek: $high. Düşük: $low. Yağış ihtimali: Yüzde $pop';
  }

  @override
  String get details => 'Ayrıntılar';

  @override
  String get feelsLike => 'Hissedilen';

  @override
  String get humidity => 'Nem';

  @override
  String get visibility => 'Görüş Mesafesi';

  @override
  String get uvIndex => 'UV indeksi';

  @override
  String get airQuality => 'Hava Kalitesi';

  @override
  String get uvLow => 'Düşük';

  @override
  String get uvModerate => 'Orta';

  @override
  String get uvHigh => 'Yüksek';

  @override
  String get uvVeryHigh => 'Çok Yüksek';

  @override
  String get uvExtreme => 'Aşırı';

  @override
  String get aqiGood => 'İyi';

  @override
  String get aqiFair => 'Makul';

  @override
  String get aqiModerate => 'Orta';

  @override
  String get aqiPoor => 'Kötü';

  @override
  String get aqiVeryPoor => 'Çok kötü';

  @override
  String get aqiExtremelyPoor => 'Son derece kötü';

  @override
  String todayForecast(Object text) {
    return 'Bugün - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Bu gece - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'en yüksek $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'En düşük $temp';
  }

  @override
  String get summaryWindLight => 'Hafif, değişken rüzgâr.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir yönünden rüzgâr, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Rüzgâr $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Yağış olasılığı %$pop.';
  }

  @override
  String get precipitation => 'Yağış';

  @override
  String get morning => 'Sabah';

  @override
  String get afternoon => 'Öğlen';

  @override
  String get evening => 'Akşam';

  @override
  String get night => 'Gece';

  @override
  String get precipNext2h => 'Önümüzdeki 2 saatte yağış:';

  @override
  String get windPressure => 'Rüzgar ve Basınç';

  @override
  String get wind => 'Rüzgar';

  @override
  String get pressure => 'Barometre';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Rüzgar: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometre: $value $unit.';
  }

  @override
  String get sunMoon => 'Güneş ve Ay';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Gün doğumu: $rise. Gün batımı: $set';
  }

  @override
  String get moonPhase0 => 'Yeni ay';

  @override
  String get moonPhase1 => 'Hilal';

  @override
  String get moonPhase2 => 'İlk dördün';

  @override
  String get moonPhase3 => 'Şişkin ay (büyüyen)';

  @override
  String get moonPhase4 => 'Dolunay';

  @override
  String get moonPhase5 => 'Şişkin ay (küçülen)';

  @override
  String get moonPhase6 => 'Son dördün';

  @override
  String get moonPhase7 => 'Hilal (küçülen)';

  @override
  String get map => 'Harita';

  @override
  String get mapHeading => 'Harita Başlığı';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Uydu';

  @override
  String get openFullMap => 'Haritayı tam ekran aç';

  @override
  String get radarScale => 'Saatte 1 ile 12 milimetre arası yağış ölçeği';

  @override
  String alertsTitle(Object place) {
    return 'Uyarılar – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Kaynak: $source';
  }

  @override
  String get loadError =>
      'Hava durumu alınamıyor.\nİnternet bağlantınızı kontrol edin.';

  @override
  String get openPhotoPage => 'Fotoğraf sayfasını aç';

  @override
  String get openOpenMeteo => 'Open-Meteo web sitesini aç';

  @override
  String get tempUnit => 'Birimler';

  @override
  String get cellularLimits => 'Hücresel Veri Sınırları';

  @override
  String get version => 'Sürüm';

  @override
  String get dataWifiOnly => 'Sadece Wi-Fi - Hücresel veri yok';

  @override
  String dataPerDay(Object mb) {
    return 'Günlük $mb MB';
  }

  @override
  String get dataUnlimited => 'Sınırsız hücresel veri';

  @override
  String get cellularLimitsInfo =>
      'Mobil veriyle arka plan fotoğrafı indirmeyi sınırlar.';

  @override
  String get credits =>
      'Hava durumu verileri: Open-Meteo.com (CC BY 4.0). Uyarılar: MeteoAlarm / NWS. Haritalar: © OpenStreetMap, radar: RainViewer, bulutlar: EUMETSAT. Fotoğraflar: Flickr, Openverse, Wikimedia Commons — haklar sahiplerine aittir.';

  @override
  String get showPhoto => 'Fotoğrafı göster';

  @override
  String get showBackground => 'Arkaplanı göster';

  @override
  String get showHighLow => 'Maks./Min. sıcaklığı göster';

  @override
  String get location => 'Yer';

  @override
  String get openAppAddPlace => 'Uygulamayı açıp bir yer ekleyin.';

  @override
  String get createWidget => 'Widget Oluştur';

  @override
  String get noWidgets => 'Ana ekranınıza bir hava durumu widget’ı ekleyin';

  @override
  String get widgetClock => 'Saatli Pogoda';

  @override
  String get widgetEmpty => 'Pogoda uygulamasını açın';

  @override
  String get condSunny => 'Güneşli';

  @override
  String get condClear => 'Açık';

  @override
  String get condMostlySunny => 'Çoğunlukla Güneşli';

  @override
  String get condMostlyClear => 'Çoğunlukla Açık';

  @override
  String get condPartlyCloudy => 'Parçalı Bulutlu';

  @override
  String get condCloudy => 'Bulutlu';

  @override
  String get condFog => 'Sis';

  @override
  String get condRime => 'Donan sis';

  @override
  String get condLightDrizzle => 'Hafif çisenti';

  @override
  String get condDrizzle => 'Çiselti';

  @override
  String get condDenseDrizzle => 'Yoğun çisenti';

  @override
  String get condFreezingDrizzle => 'Donan Çiselti';

  @override
  String get condLightRain => 'Hafif yağmur';

  @override
  String get condRain => 'Yağmur';

  @override
  String get condHeavyRain => 'Şiddetli Yağmur';

  @override
  String get condFreezingRain => 'Donan Yağmur';

  @override
  String get condLightSnow => 'Hafif kar';

  @override
  String get condSnow => 'Kar';

  @override
  String get condHeavySnow => 'Şiddetli Kar';

  @override
  String get condSnowGrains => 'Kar taneleri';

  @override
  String get condLightShowers => 'Aralıklarla Sağanak Yağışlar';

  @override
  String get condShowers => 'Sağanak';

  @override
  String get condViolentShowers => 'Şiddetli sağanak';

  @override
  String get condLightSnowShowers => 'Aralıklarla Kar Sağanakları';

  @override
  String get condSnowShowers => 'Kar Sağanakları';

  @override
  String get condThunder => 'Gök Gürültülü Fırtınalar';

  @override
  String get condThunderHail => 'Dolulu gök gürültülü fırtına';

  @override
  String get sumSunny => 'Güneşli';

  @override
  String get sumMostlySunny => 'Çoğunlukla Güneşli';

  @override
  String get sumMostlyClear => 'Çoğunlukla Açık';

  @override
  String get sumPartlyCloudy => 'Parçalı Bulutlu';
}
