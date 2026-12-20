// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get widgetSettings => 'Настройки виджета';

  @override
  String get currentLocation => 'Текущее местоположение';

  @override
  String get addCity => 'Добавить город';

  @override
  String get editLocations => 'Изменить местоположения';

  @override
  String get myLocations => 'Мои местоположения';

  @override
  String get settings => 'Настройки';

  @override
  String get noLocations => 'Место не выбрано';

  @override
  String get on => 'Вкл.';

  @override
  String get off => 'Выкл.';

  @override
  String deleteLocation(Object name) {
    return 'Удалить: $name';
  }

  @override
  String get searchHint => 'Введите город или почтовый индекс';

  @override
  String get noConnection => 'Подключение отсутствует';

  @override
  String get close => 'Закрыть';

  @override
  String get done => 'Готово';

  @override
  String get retry => 'Повторить';

  @override
  String get menu => 'Меню';

  @override
  String get tools => 'Инструменты';

  @override
  String get lowAccuracy => 'Низкая точность определения местоположения';

  @override
  String get locationServicesOff =>
      'Службы определения местоположения отключены';

  @override
  String get locationRationale =>
      'Приложению Pogoda требуются сведения о местоположении вашего устройства для предоставления местного прогноза погоды';

  @override
  String get enableLocation => 'Включить определение местоположения';

  @override
  String get allow => 'Разрешить доступ';

  @override
  String get removeCurrentLocation => 'Удалить текущее местоположение';

  @override
  String temperatureLabel(Object temp) {
    return 'Температура сейчас: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Макс. температура сегодня: $high, Мин. температура сегодня: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Охлаждение ветром $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, источник: ';
  }

  @override
  String get poweredByOpenMeteo => 'Данные о погоде: Open-Meteo';

  @override
  String get forecast => 'Прогноз';

  @override
  String get forecastHeading => 'Заголовок раздела «Прогноз»';

  @override
  String get fiveDays => '5 дн.';

  @override
  String get tenDays => '10 дн.';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Макс.: $high. Мин.: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Макс.: $high. Мин.: $low. Вероятность осадков: $pop проц.';
  }

  @override
  String get details => 'Подробности';

  @override
  String get feelsLike => 'Ощущается как';

  @override
  String get humidity => 'Влажность';

  @override
  String get visibility => 'Видимость';

  @override
  String get uvIndex => 'УФ-индекс';

  @override
  String get airQuality => 'Качество воздуха';

  @override
  String get uvLow => 'Низкий';

  @override
  String get uvModerate => 'Средний';

  @override
  String get uvHigh => 'Высокий';

  @override
  String get uvVeryHigh => 'Оч. высокий';

  @override
  String get uvExtreme => 'Экстремально высокий';

  @override
  String get aqiGood => 'Хорошее';

  @override
  String get aqiFair => 'Удовлетворительное';

  @override
  String get aqiModerate => 'Умеренное';

  @override
  String get aqiPoor => 'Плохое';

  @override
  String get aqiVeryPoor => 'Очень плохое';

  @override
  String get aqiExtremelyPoor => 'Крайне плохое';

  @override
  String todayForecast(Object text) {
    return 'Сегодня днем: $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Сегодня вечером: $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'максимальная температура $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Минимальная температура $temp';
  }

  @override
  String get summaryWindLight => 'Слабый переменный ветер.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Ветер $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Ветер $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Вероятность осадков $pop%.';
  }

  @override
  String get precipitation => 'Осадки';

  @override
  String get morning => 'Утро';

  @override
  String get afternoon => 'День';

  @override
  String get evening => 'Вечер';

  @override
  String get night => 'Ночь';

  @override
  String get precipNext2h => 'Осадки в ближайшие 2 часа:';

  @override
  String get windPressure => 'Ветер и давление';

  @override
  String get wind => 'Ветер';

  @override
  String get pressure => 'Барометр';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Ветер: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Барометр: $value $unit.';
  }

  @override
  String get sunMoon => 'Солнце и луна';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Восход: $rise. Закат: $set';
  }

  @override
  String get moonPhase0 => 'Новолуние';

  @override
  String get moonPhase1 => 'Растущий серп';

  @override
  String get moonPhase2 => 'Первая четверть';

  @override
  String get moonPhase3 => 'Растущая Луна';

  @override
  String get moonPhase4 => 'Полнолуние';

  @override
  String get moonPhase5 => 'Убывающая Луна';

  @override
  String get moonPhase6 => 'Третья четверть';

  @override
  String get moonPhase7 => 'Убывающий серп';

  @override
  String get map => 'Карта';

  @override
  String get mapHeading => 'Заголовок раздела «Карта»';

  @override
  String get radar => 'Радар';

  @override
  String get satellite => 'Спутник';

  @override
  String get openFullMap => 'Открыть карту на весь экран';

  @override
  String get radarScale => 'Шкала осадков от 1 до 12 миллиметров в час';

  @override
  String alertsTitle(Object place) {
    return 'Предупреждения – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Источник: $source';
  }

  @override
  String get loadError =>
      'Не удалось получить погоду.\nПроверьте подключение к интернету.';

  @override
  String get openPhotoPage => 'Открыть страницу фото';

  @override
  String get openOpenMeteo => 'Открыть сайт Open-Meteo';

  @override
  String get tempUnit => 'Единицы';

  @override
  String get cellularLimits => 'Пределы мобильных данных';

  @override
  String get version => 'Версия';

  @override
  String get dataWifiOnly =>
      'Только Wi-Fi. Запретить передачу мобильных данных';

  @override
  String dataPerDay(Object mb) {
    return '$mb МБ в день';
  }

  @override
  String get dataUnlimited => 'Не ограничивать объем мобильных данных';

  @override
  String get cellularLimitsInfo =>
      'Ограничивает загрузку фоновых фото через мобильную сеть.';

  @override
  String get credits =>
      'Данные о погоде: Open-Meteo.com (CC BY 4.0). Предупреждения: MeteoAlarm / NWS. Карты: © OpenStreetMap, радар: RainViewer, облака: EUMETSAT. Фото: Flickr, Openverse, Wikimedia Commons — права принадлежат авторам.';

  @override
  String get showPhoto => 'Показывать фото';

  @override
  String get showBackground => 'Показывать фон';

  @override
  String get showHighLow => 'Показывать макс./мин. температуру';

  @override
  String get location => 'Местоположение';

  @override
  String get openAppAddPlace => 'Откройте приложение и добавьте место.';

  @override
  String get createWidget => 'Создать виджет';

  @override
  String get noWidgets => 'Добавить виджет погоды на главный экран';

  @override
  String get widgetClock => 'Pogoda с часами';

  @override
  String get widgetEmpty => 'Откройте приложение Pogoda';

  @override
  String get condSunny => 'Солнечно';

  @override
  String get condClear => 'Ясно';

  @override
  String get condMostlySunny => 'В основном солнечно';

  @override
  String get condMostlyClear => 'Малооблачно';

  @override
  String get condPartlyCloudy => 'Небольшая облачность';

  @override
  String get condCloudy => 'Облачно';

  @override
  String get condFog => 'Туман';

  @override
  String get condRime => 'Изморозь';

  @override
  String get condLightDrizzle => 'Слабая морось';

  @override
  String get condDrizzle => 'Морось';

  @override
  String get condDenseDrizzle => 'Сильная морось';

  @override
  String get condFreezingDrizzle => 'Замерзающая морось';

  @override
  String get condLightRain => 'Небольшой дождь';

  @override
  String get condRain => 'Дождь';

  @override
  String get condHeavyRain => 'Сильный дождь';

  @override
  String get condFreezingRain => 'Ледяной дождь';

  @override
  String get condLightSnow => 'Небольшой снег';

  @override
  String get condSnow => 'Снег';

  @override
  String get condHeavySnow => 'Сильный снегопад';

  @override
  String get condSnowGrains => 'Снежные зёрна';

  @override
  String get condLightShowers => 'Местами проливные дожди';

  @override
  String get condShowers => 'Ливни';

  @override
  String get condViolentShowers => 'Сильные ливни';

  @override
  String get condLightSnowShowers => 'Местами небольшой снег';

  @override
  String get condSnowShowers => 'Снегопад';

  @override
  String get condThunder => 'Грозы';

  @override
  String get condThunderHail => 'Гроза с градом';

  @override
  String get sumSunny => 'Солнечно';

  @override
  String get sumMostlySunny => 'В основном солнечно';

  @override
  String get sumMostlyClear => 'Малооблачно';

  @override
  String get sumPartlyCloudy => 'Небольшая облачность';
}
