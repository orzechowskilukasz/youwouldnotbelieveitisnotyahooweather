// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get widgetSettings => 'Widget 设置';

  @override
  String get currentLocation => '目前位置';

  @override
  String get addCity => '添加城市';

  @override
  String get editLocations => '编辑地点';

  @override
  String get myLocations => '我的地点';

  @override
  String get settings => '设置';

  @override
  String get noLocations => '未选任何地点';

  @override
  String get on => '开';

  @override
  String get off => '关';

  @override
  String deleteLocation(Object name) {
    return '删除：$name';
  }

  @override
  String get searchHint => '输入城市名或邮编';

  @override
  String get noConnection => '无连接';

  @override
  String get close => '关闭';

  @override
  String get done => '完成';

  @override
  String get retry => '重试';

  @override
  String get menu => '菜单';

  @override
  String get tools => '工具';

  @override
  String get lowAccuracy => '定位准确度低';

  @override
  String get locationServicesOff => '定位服务已禁用';

  @override
  String get locationRationale => 'Pogoda 需要访问您设备的位置信息，才能提供本地天气预报';

  @override
  String get enableLocation => '启用定位服务';

  @override
  String get allow => '允许访问';

  @override
  String get removeCurrentLocation => '移除当前位置';

  @override
  String temperatureLabel(Object temp) {
    return '当前温度：$temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return '今日最高：$high, 今日最低：$low';
  }

  @override
  String windChill(Object temp) {
    return '风寒 $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author，来源：';
  }

  @override
  String get poweredByOpenMeteo => '天气数据：Open-Meteo';

  @override
  String get forecast => '预报';

  @override
  String get forecastHeading => '预报标题';

  @override
  String get fiveDays => '5天';

  @override
  String get tenDays => '10天';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day。$condition。高温：$high。低温：$low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day。$condition。高温：$high。低温：$low。降雨机会百分率：$pop';
  }

  @override
  String get details => '详细信息';

  @override
  String get feelsLike => '体感温度';

  @override
  String get humidity => '湿度';

  @override
  String get visibility => '能见度';

  @override
  String get uvIndex => '紫外线指数';

  @override
  String get airQuality => '空气质量';

  @override
  String get uvLow => '弱';

  @override
  String get uvModerate => '中';

  @override
  String get uvHigh => '强';

  @override
  String get uvVeryHigh => '很强';

  @override
  String get uvExtreme => '特别强';

  @override
  String get aqiGood => '优';

  @override
  String get aqiFair => '良';

  @override
  String get aqiModerate => '中等';

  @override
  String get aqiPoor => '差';

  @override
  String get aqiVeryPoor => '很差';

  @override
  String get aqiExtremelyPoor => '极差';

  @override
  String todayForecast(Object text) {
    return '今天 - $text';
  }

  @override
  String tonightForecast(Object text) {
    return '今晚 - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return '最高气温 $temp';
  }

  @override
  String summaryLow(Object temp) {
    return '最低气温 $temp';
  }

  @override
  String get summaryWindLight => '微风，风向不定。';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir风，$low–$high $unit。';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return '风速 $low–$high $unit。';
  }

  @override
  String summaryPop(Object pop) {
    return '降水概率 $pop%。';
  }

  @override
  String get precipitation => '降雨';

  @override
  String get morning => '早上';

  @override
  String get afternoon => '下午';

  @override
  String get evening => '傍晚';

  @override
  String get night => '晚上';

  @override
  String get precipNext2h => '未来 2 小时降水：';

  @override
  String get windPressure => '风速和气压';

  @override
  String get wind => '风速';

  @override
  String get pressure => '气压';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return '风：$speed $unit $dir。';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return '气压：$value $unit。';
  }

  @override
  String get sunMoon => '太阳和月亮';

  @override
  String sunLabel(Object rise, Object set) {
    return '日出：$rise。日落：$set';
  }

  @override
  String get moonPhase0 => '新月';

  @override
  String get moonPhase1 => '眉月';

  @override
  String get moonPhase2 => '上弦月';

  @override
  String get moonPhase3 => '盈凸月';

  @override
  String get moonPhase4 => '满月';

  @override
  String get moonPhase5 => '亏凸月';

  @override
  String get moonPhase6 => '下弦月';

  @override
  String get moonPhase7 => '残月';

  @override
  String get map => '地图';

  @override
  String get mapHeading => '地图标题';

  @override
  String get radar => '雷达';

  @override
  String get satellite => '卫星地图';

  @override
  String get openFullMap => '全屏打开地图';

  @override
  String get radarScale => '降水量刻度：每小时 1 至 12 毫米';

  @override
  String alertsTitle(Object place) {
    return '示警 – $place';
  }

  @override
  String alertSource(Object source) {
    return '来源：$source';
  }

  @override
  String get loadError => '无法获取天气。\n请检查网络连接。';

  @override
  String get openPhotoPage => '打开照片页面';

  @override
  String get openOpenMeteo => '打开 Open-Meteo 网站';

  @override
  String get tempUnit => '单位';

  @override
  String get cellularLimits => '手机网络数据限制';

  @override
  String get version => '版本';

  @override
  String get dataWifiOnly => '仅 Wi-Fi - 无手机网络数据';

  @override
  String dataPerDay(Object mb) {
    return '每天 $mb MB';
  }

  @override
  String get dataUnlimited => '无限制的手机网络数据';

  @override
  String get cellularLimitsInfo => '限制通过移动数据下载背景照片。';

  @override
  String get credits =>
      '天气数据：Open-Meteo.com (CC BY 4.0). 预警：MeteoAlarm / NWS. 地图：© OpenStreetMap, 雷达：RainViewer, 云图：EUMETSAT. 照片：Flickr, Openverse, Wikimedia Commons — 版权归原作者所有。';

  @override
  String get showPhoto => '显示照片';

  @override
  String get showBackground => '显示背景';

  @override
  String get showHighLow => '显示最高/最低温度';

  @override
  String get location => '地点';

  @override
  String get openAppAddPlace => '请打开应用并添加地点。';

  @override
  String get createWidget => '创建 Widget';

  @override
  String get noWidgets => '在主画面中添加天气Widget';

  @override
  String get widgetClock => 'Pogoda 时钟';

  @override
  String get widgetEmpty => '请打开 Pogoda 应用';

  @override
  String get condSunny => '晴朗';

  @override
  String get condClear => '晴朗';

  @override
  String get condMostlySunny => '晴间多云';

  @override
  String get condMostlyClear => '大部晴朗';

  @override
  String get condPartlyCloudy => '局部多云';

  @override
  String get condCloudy => '多云';

  @override
  String get condFog => '雾';

  @override
  String get condRime => '冻雾';

  @override
  String get condLightDrizzle => '小毛毛雨';

  @override
  String get condDrizzle => '毛雨';

  @override
  String get condDenseDrizzle => '浓毛毛雨';

  @override
  String get condFreezingDrizzle => '冻毛雨';

  @override
  String get condLightRain => '小雨';

  @override
  String get condRain => '雨';

  @override
  String get condHeavyRain => '暴雨';

  @override
  String get condFreezingRain => '冻雨';

  @override
  String get condLightSnow => '小雪';

  @override
  String get condSnow => '雪';

  @override
  String get condHeavySnow => '暴雪';

  @override
  String get condSnowGrains => '米雪';

  @override
  String get condLightShowers => '零星阵雨';

  @override
  String get condShowers => '阵雨';

  @override
  String get condViolentShowers => '强阵雨';

  @override
  String get condLightSnowShowers => '零星阵雪';

  @override
  String get condSnowShowers => '阵雪';

  @override
  String get condThunder => '雷雨';

  @override
  String get condThunderHail => '雷暴伴有冰雹';

  @override
  String get sumSunny => '晴朗';

  @override
  String get sumMostlySunny => '晴间多云';

  @override
  String get sumMostlyClear => '大部晴朗';

  @override
  String get sumPartlyCloudy => '局部多云';
}

/// The translations for Chinese, as used in Hong Kong (`zh_HK`).
class AppLocalizationsZhHk extends AppLocalizationsZh {
  AppLocalizationsZhHk() : super('zh_HK');

  @override
  String get widgetSettings => 'Widget 工具設定';

  @override
  String get addCity => '加入城市';

  @override
  String get editLocations => '編輯地點';

  @override
  String get myLocations => '我的地點選單';

  @override
  String get settings => '設定';

  @override
  String get noLocations => '未選擇位置';

  @override
  String get on => '啟用';

  @override
  String get off => '停用';

  @override
  String deleteLocation(Object name) {
    return '刪除：$name';
  }

  @override
  String get searchHint => '輸入城市名或郵遞區號';

  @override
  String get noConnection => '沒有連線';

  @override
  String get close => '關閉';

  @override
  String get retry => '重試';

  @override
  String get menu => '選單';

  @override
  String get lowAccuracy => '位置準確度低';

  @override
  String get locationServicesOff => '已停用地點服務';

  @override
  String get locationRationale => 'Pogoda 需要存取你的裝置地點，才能提供本地天氣預測';

  @override
  String get enableLocation => '開啟地點';

  @override
  String get allow => '允許存取';

  @override
  String get removeCurrentLocation => '移除目前位置';

  @override
  String temperatureLabel(Object temp) {
    return '目前溫度：$temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return '今日高溫：$high, 今日低溫：$low';
  }

  @override
  String windChill(Object temp) {
    return '風冷 $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author，來源：';
  }

  @override
  String get poweredByOpenMeteo => '天氣資料：Open-Meteo';

  @override
  String get forecast => '天氣預報';

  @override
  String get forecastHeading => '天氣預報標題';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day。$condition. 高溫：$high. 低溫：$low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day。$condition. 高溫：$high. 低溫：$low. 降雨機率：百分之 $pop';
  }

  @override
  String get details => '詳細資料';

  @override
  String get feelsLike => '體感溫度';

  @override
  String get humidity => '濕度';

  @override
  String get visibility => '能見度';

  @override
  String get uvIndex => 'UV 指數';

  @override
  String get airQuality => '空氣質素';

  @override
  String get uvLow => '最低';

  @override
  String get uvHigh => '最高';

  @override
  String get uvVeryHigh => '非常高';

  @override
  String get uvExtreme => '極高';

  @override
  String get aqiGood => '優';

  @override
  String get aqiModerate => '普通';

  @override
  String get aqiExtremelyPoor => '極差';

  @override
  String todayForecast(Object text) {
    return '今日 - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return '最高溫 $temp';
  }

  @override
  String summaryLow(Object temp) {
    return '最低溫 $temp';
  }

  @override
  String get summaryWindLight => '微風，風向不定。';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir風，$low–$high $unit。';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return '風速 $low–$high $unit。';
  }

  @override
  String summaryPop(Object pop) {
    return '降雨機率 $pop%。';
  }

  @override
  String get precipitation => '降雨機率';

  @override
  String get morning => '上午';

  @override
  String get evening => '晚間';

  @override
  String get night => '夜晚';

  @override
  String get precipNext2h => '未來 2 小時降水：';

  @override
  String get windPressure => '風速和氣壓';

  @override
  String get wind => '風速';

  @override
  String get pressure => '氣壓';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return '風速：$speed $unit $dir。';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return '氣壓：$value $unit。';
  }

  @override
  String get sunMoon => '太陽和月亮';

  @override
  String sunLabel(Object rise, Object set) {
    return '日出：$rise. 日落：$set';
  }

  @override
  String get moonPhase4 => '滿月';

  @override
  String get moonPhase5 => '虧凸月';

  @override
  String get moonPhase7 => '殘月';

  @override
  String get map => '地圖';

  @override
  String get mapHeading => '地圖標題';

  @override
  String get radar => '雷達';

  @override
  String get satellite => '人造衛星';

  @override
  String get openFullMap => '以全螢幕開啟地圖';

  @override
  String get radarScale => '降水量刻度：每小時 1 至 12 毫米';

  @override
  String alertsTitle(Object place) {
    return '警報 – $place';
  }

  @override
  String alertSource(Object source) {
    return '來源：$source';
  }

  @override
  String get loadError => '無法取得天氣資訊。\n請檢查網路連線。';

  @override
  String get openPhotoPage => '開啟相片頁面';

  @override
  String get openOpenMeteo => '開啟 Open-Meteo 網站';

  @override
  String get tempUnit => '單位';

  @override
  String get cellularLimits => '流動數據限制';

  @override
  String get dataWifiOnly => '僅限 Wi-Fi - 無流動數據';

  @override
  String dataPerDay(Object mb) {
    return '每日 $mb MB';
  }

  @override
  String get dataUnlimited => '無限流動數據';

  @override
  String get cellularLimitsInfo => '限制透過行動數據下載背景相片。';

  @override
  String get credits =>
      '天氣資料：Open-Meteo.com (CC BY 4.0). 警報：MeteoAlarm / NWS. 地圖：© OpenStreetMap, 雷達：RainViewer, 雲圖：EUMETSAT. 相片：Flickr, Openverse, Wikimedia Commons — 版權歸原作者所有。';

  @override
  String get showPhoto => '顯示相片';

  @override
  String get showBackground => '顯示背景';

  @override
  String get showHighLow => '顯示最高/最低溫度';

  @override
  String get location => '地點';

  @override
  String get openAppAddPlace => '請開啟應用程式並新增地點。';

  @override
  String get createWidget => '建立 Widget 工具';

  @override
  String get noWidgets => '在主畫面中加入天氣 Widget';

  @override
  String get widgetClock => 'Pogoda 時鐘';

  @override
  String get widgetEmpty => '請開啟 Pogoda 應用程式';

  @override
  String get condClear => '天晴';

  @override
  String get condMostlySunny => '大致晴朗';

  @override
  String get condMostlyClear => '大致天晴';

  @override
  String get condPartlyCloudy => '晴間多雲';

  @override
  String get condCloudy => '陰天';

  @override
  String get condFog => '霧';

  @override
  String get condRime => '凍霧';

  @override
  String get condDrizzle => '毛毛雨';

  @override
  String get condDenseDrizzle => '濃毛毛雨';

  @override
  String get condFreezingDrizzle => '凍毛雨';

  @override
  String get condHeavyRain => '大雨';

  @override
  String get condFreezingRain => '凍雨';

  @override
  String get condSnow => '下雪';

  @override
  String get condHeavySnow => '大雪';

  @override
  String get condLightShowers => '零星陣雨';

  @override
  String get condShowers => '陣雨';

  @override
  String get condViolentShowers => '強陣雨';

  @override
  String get condLightSnowShowers => '零星陣雪';

  @override
  String get condSnowShowers => '陣雪';

  @override
  String get condThunderHail => '雷雨伴有冰雹';

  @override
  String get sumMostlySunny => '大致晴朗';

  @override
  String get sumMostlyClear => '大致天晴';

  @override
  String get sumPartlyCloudy => '晴間多雲';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get widgetSettings => '小工具設定';

  @override
  String get currentLocation => '目前地點';

  @override
  String get addCity => '新增城市';

  @override
  String get editLocations => '編輯地點';

  @override
  String get myLocations => '我的地點選單';

  @override
  String get settings => '設定';

  @override
  String get noLocations => '未選任何地點';

  @override
  String get on => '開';

  @override
  String get off => '關';

  @override
  String deleteLocation(Object name) {
    return '刪除：$name';
  }

  @override
  String get searchHint => '輸入城市名或郵遞區號';

  @override
  String get noConnection => '沒有連線';

  @override
  String get close => '關閉';

  @override
  String get retry => '重試';

  @override
  String get menu => '選單';

  @override
  String get lowAccuracy => '定位精準度低';

  @override
  String get locationServicesOff => '已停用定位服務';

  @override
  String get locationRationale => 'Pogoda 必須存取裝置定位資訊，才能提供您所在地點的天氣預報';

  @override
  String get enableLocation => '開啟定位服務';

  @override
  String get allow => '允許存取';

  @override
  String get removeCurrentLocation => '移除目前地點';

  @override
  String temperatureLabel(Object temp) {
    return '目前溫度：$temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return '今日高溫：$high, 今日低溫：$low';
  }

  @override
  String windChill(Object temp) {
    return '風寒指數 $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author，來源：';
  }

  @override
  String get poweredByOpenMeteo => '天氣資料：Open-Meteo';

  @override
  String get forecast => '天氣預報';

  @override
  String get forecastHeading => '天氣預報標題';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day。$condition。最高：$high。最低：$low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day。$condition。最高：$high。最低：$low。降雨機率：百分之 $pop';
  }

  @override
  String get details => '詳細資料';

  @override
  String get feelsLike => '體感溫度';

  @override
  String get humidity => '濕度';

  @override
  String get visibility => '能見度';

  @override
  String get uvIndex => '紫外線指數';

  @override
  String get airQuality => '空氣品質';

  @override
  String get uvLow => '低';

  @override
  String get uvHigh => '高';

  @override
  String get uvVeryHigh => '很高';

  @override
  String get uvExtreme => '極高';

  @override
  String get aqiGood => '優';

  @override
  String get aqiModerate => '普通';

  @override
  String get aqiExtremelyPoor => '極差';

  @override
  String summaryHigh(Object temp) {
    return '最高溫 $temp';
  }

  @override
  String summaryLow(Object temp) {
    return '最低溫 $temp';
  }

  @override
  String get summaryWindLight => '微風，風向不定。';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir風，$low–$high $unit。';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return '風速 $low–$high $unit。';
  }

  @override
  String summaryPop(Object pop) {
    return '降雨機率 $pop%。';
  }

  @override
  String get morning => '早晨';

  @override
  String get precipNext2h => '未來 2 小時降水：';

  @override
  String get windPressure => '風速和氣壓';

  @override
  String get wind => '風速';

  @override
  String get pressure => '氣壓';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return '風向：$speed $unit $dir。';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return '氣壓：$value $unit。';
  }

  @override
  String get sunMoon => '日月交替';

  @override
  String get moonPhase4 => '滿月';

  @override
  String get moonPhase5 => '虧凸月';

  @override
  String get moonPhase7 => '殘月';

  @override
  String get map => '地圖';

  @override
  String get mapHeading => '地圖標題';

  @override
  String get radar => '雷達';

  @override
  String get satellite => '衛星雲圖';

  @override
  String get openFullMap => '以全螢幕開啟地圖';

  @override
  String get radarScale => '降水量刻度：每小時 1 至 12 毫米';

  @override
  String alertsTitle(Object place) {
    return '警示 – $place';
  }

  @override
  String alertSource(Object source) {
    return '來源：$source';
  }

  @override
  String get loadError => '無法取得天氣資訊。\n請檢查網路連線。';

  @override
  String get openPhotoPage => '開啟相片頁面';

  @override
  String get openOpenMeteo => '開啟 Open-Meteo 網站';

  @override
  String get tempUnit => '單位';

  @override
  String get cellularLimits => '行動數據限制';

  @override
  String get dataWifiOnly => '僅限 Wi-Fi - 無行動數據';

  @override
  String get dataUnlimited => '無限制的行動數據';

  @override
  String get cellularLimitsInfo => '限制透過行動數據下載背景相片。';

  @override
  String get credits =>
      '天氣資料：Open-Meteo.com (CC BY 4.0). 警報：MeteoAlarm / NWS. 地圖：© OpenStreetMap, 雷達：RainViewer, 雲圖：EUMETSAT. 相片：Flickr, Openverse, Wikimedia Commons — 版權歸原作者所有。';

  @override
  String get showPhoto => '顯示相片';

  @override
  String get showBackground => '顯示背景';

  @override
  String get showHighLow => '顯示最高/最低溫度';

  @override
  String get location => '地點';

  @override
  String get openAppAddPlace => '請開啟應用程式並新增地點。';

  @override
  String get createWidget => '建立小工具';

  @override
  String get noWidgets => '在主畫面中新增氣象小工具';

  @override
  String get widgetClock => 'Pogoda 時鐘';

  @override
  String get widgetEmpty => '請開啟 Pogoda 應用程式';

  @override
  String get condClear => '晴';

  @override
  String get condMostlySunny => '晴時多雲';

  @override
  String get condMostlyClear => '夜間晴時多雲';

  @override
  String get condPartlyCloudy => '局部多雲';

  @override
  String get condCloudy => '陰';

  @override
  String get condFog => '霧';

  @override
  String get condRime => '凍霧';

  @override
  String get condDrizzle => '毛毛雨';

  @override
  String get condDenseDrizzle => '濃毛毛雨';

  @override
  String get condFreezingDrizzle => '凍毛雨';

  @override
  String get condHeavyRain => '大雨';

  @override
  String get condFreezingRain => '凍雨';

  @override
  String get condHeavySnow => '大雪';

  @override
  String get condLightShowers => '零星陣雨';

  @override
  String get condShowers => '陣雨';

  @override
  String get condViolentShowers => '強陣雨';

  @override
  String get condLightSnowShowers => '零星陣雪';

  @override
  String get condSnowShowers => '陣雪';

  @override
  String get condThunderHail => '雷雨伴有冰雹';

  @override
  String get sumMostlySunny => '晴時多雲';

  @override
  String get sumMostlyClear => '夜間晴時多雲';

  @override
  String get sumPartlyCloudy => '局部多雲';
}
