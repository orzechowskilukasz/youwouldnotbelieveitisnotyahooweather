// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get widgetSettings => 'ウィジェットの設定';

  @override
  String get currentLocation => '現在地';

  @override
  String get addCity => '都市を追加';

  @override
  String get editLocations => 'ロケーションを編集';

  @override
  String get myLocations => 'マイロケーション';

  @override
  String get settings => '設定';

  @override
  String get noLocations => '場所が選択されていません';

  @override
  String get on => 'オン';

  @override
  String get off => 'オフ';

  @override
  String deleteLocation(Object name) {
    return '削除: $name';
  }

  @override
  String get searchHint => '都市名または郵便番号を入力';

  @override
  String get noConnection => '接続がありません';

  @override
  String get close => '閉じる';

  @override
  String get done => '完了';

  @override
  String get retry => '再試行';

  @override
  String get menu => 'メニュー';

  @override
  String get tools => 'ツール';

  @override
  String get lowAccuracy => 'ロケーションの精度が低くなっています';

  @override
  String get locationServicesOff => '位置情報サービスが無効です';

  @override
  String get locationRationale => 'Pogoda で地域の予報を表示するには、デバイスの位置情報へのアクセスが必要です';

  @override
  String get enableLocation => '位置情報をオンにする';

  @override
  String get allow => 'アクセスを許可';

  @override
  String get removeCurrentLocation => '現在地を削除';

  @override
  String temperatureLabel(Object temp) {
    return '現在の気温: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return '今日の最高気温: $high, 今日の最低気温: $low';
  }

  @override
  String windChill(Object temp) {
    return '風冷え$temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author、情報源:';
  }

  @override
  String get poweredByOpenMeteo => '気象データ：Open-Meteo';

  @override
  String get forecast => '予報';

  @override
  String get forecastHeading => '予報の見出し';

  @override
  String get fiveDays => '5 日間';

  @override
  String get tenDays => '10 日間';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day。$condition. 最高気温:$high. 最低気温: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day。$condition。高:$high。低:$low。降水確率:$popパーセント';
  }

  @override
  String get details => '詳細';

  @override
  String get feelsLike => '体感気温';

  @override
  String get humidity => '湿度';

  @override
  String get visibility => '視程';

  @override
  String get uvIndex => '紫外線指数';

  @override
  String get airQuality => '大気質';

  @override
  String get uvLow => '低い';

  @override
  String get uvModerate => '中程度';

  @override
  String get uvHigh => '高い';

  @override
  String get uvVeryHigh => '特に高い';

  @override
  String get uvExtreme => '非常に強い';

  @override
  String get aqiGood => '良い';

  @override
  String get aqiFair => 'まあまあ';

  @override
  String get aqiModerate => '普通';

  @override
  String get aqiPoor => '悪い';

  @override
  String get aqiVeryPoor => '非常に悪い';

  @override
  String get aqiExtremelyPoor => '極めて悪い';

  @override
  String todayForecast(Object text) {
    return '今日 - $text';
  }

  @override
  String tonightForecast(Object text) {
    return '今夜 - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return '最高気温 $temp';
  }

  @override
  String summaryLow(Object temp) {
    return '最低気温 $temp';
  }

  @override
  String get summaryWindLight => '弱い風、風向は不定。';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dirの風、$low～$high $unit。';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return '風 $low～$high $unit。';
  }

  @override
  String summaryPop(Object pop) {
    return '降水確率 $pop%。';
  }

  @override
  String get precipitation => '降水量';

  @override
  String get morning => '午前';

  @override
  String get afternoon => '午後';

  @override
  String get evening => '夕方';

  @override
  String get night => '夜';

  @override
  String get precipNext2h => '今後2時間の降水:';

  @override
  String get windPressure => '風および気圧';

  @override
  String get wind => '風';

  @override
  String get pressure => '気圧';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return '風:$speed $unit $dir。';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return '気圧:$value $unit。';
  }

  @override
  String get sunMoon => '太陽と月';

  @override
  String sunLabel(Object rise, Object set) {
    return '日の出:$rise。日没: $set';
  }

  @override
  String get moonPhase0 => '新月';

  @override
  String get moonPhase1 => '三日月';

  @override
  String get moonPhase2 => '上弦';

  @override
  String get moonPhase3 => '十一日月';

  @override
  String get moonPhase4 => '満月';

  @override
  String get moonPhase5 => '十九日月';

  @override
  String get moonPhase6 => '下弦';

  @override
  String get moonPhase7 => '二十六日月';

  @override
  String get map => '地図';

  @override
  String get mapHeading => '地図の見出し';

  @override
  String get radar => 'レーダー';

  @override
  String get satellite => '航空写真';

  @override
  String get openFullMap => '地図を全画面で開く';

  @override
  String get radarScale => '降水量スケール（1～12 mm/時）';

  @override
  String alertsTitle(Object place) {
    return '警報・注意報 – $place';
  }

  @override
  String alertSource(Object source) {
    return '情報源: $source';
  }

  @override
  String get loadError => '天気を取得できません。\nインターネット接続を確認してください。';

  @override
  String get openPhotoPage => '写真のページを開く';

  @override
  String get openOpenMeteo => 'Open-Meteo のサイトを開く';

  @override
  String get tempUnit => '単位';

  @override
  String get cellularLimits => 'モバイルデータ制限';

  @override
  String get version => 'バージョン';

  @override
  String get dataWifiOnly => 'Wi-Fiのみ - モバイルデータなし';

  @override
  String dataPerDay(Object mb) {
    return '1日${mb}MBまで';
  }

  @override
  String get dataUnlimited => '無制限のモバイルデータ';

  @override
  String get cellularLimitsInfo => 'モバイルデータ通信での背景写真のダウンロードを制限します。';

  @override
  String get credits =>
      '気象データ：Open-Meteo.com (CC BY 4.0). 警報：MeteoAlarm / NWS. 地図：© OpenStreetMap, レーダー：RainViewer, 雲：EUMETSAT. 写真：Flickr, Openverse, Wikimedia Commons — 権利は各作者に帰属します。';

  @override
  String get showPhoto => '写真を表示';

  @override
  String get showBackground => '背景を表示';

  @override
  String get showHighLow => '最高・最低気温の表示';

  @override
  String get location => 'ロケーション';

  @override
  String get openAppAddPlace => 'アプリを開いて場所を追加してください。';

  @override
  String get createWidget => 'ウィジェットを作成';

  @override
  String get noWidgets => 'ホーム画面に天気ウィジェットを追加';

  @override
  String get widgetClock => 'Pogoda（時計付き）';

  @override
  String get widgetEmpty => 'Pogoda アプリを開いてください';

  @override
  String get condSunny => '快晴';

  @override
  String get condClear => '晴天';

  @override
  String get condMostlySunny => 'ほぼ快晴';

  @override
  String get condMostlyClear => 'ほぼ晴れ';

  @override
  String get condPartlyCloudy => '曇り時々晴れ';

  @override
  String get condCloudy => '曇り';

  @override
  String get condFog => '霧';

  @override
  String get condRime => '着氷性の霧';

  @override
  String get condLightDrizzle => '弱い霧雨';

  @override
  String get condDrizzle => '霧雨';

  @override
  String get condDenseDrizzle => '強い霧雨';

  @override
  String get condFreezingDrizzle => '着氷性の霧雨';

  @override
  String get condLightRain => '弱い雨';

  @override
  String get condRain => '雨';

  @override
  String get condHeavyRain => '大雨';

  @override
  String get condFreezingRain => '凍雨';

  @override
  String get condLightSnow => '弱い雪';

  @override
  String get condSnow => '雪';

  @override
  String get condHeavySnow => '大雪';

  @override
  String get condSnowGrains => '霧雪';

  @override
  String get condLightShowers => '所によりにわか雨';

  @override
  String get condShowers => 'にわか雨';

  @override
  String get condViolentShowers => '激しいにわか雨';

  @override
  String get condLightSnowShowers => '所によりにわか雪';

  @override
  String get condSnowShowers => 'にわか雪';

  @override
  String get condThunder => '雷雨';

  @override
  String get condThunderHail => '雹を伴う雷雨';

  @override
  String get sumSunny => '快晴';

  @override
  String get sumMostlySunny => 'ほぼ快晴';

  @override
  String get sumMostlyClear => 'ほぼ晴れ';

  @override
  String get sumPartlyCloudy => '曇り時々晴れ';
}
