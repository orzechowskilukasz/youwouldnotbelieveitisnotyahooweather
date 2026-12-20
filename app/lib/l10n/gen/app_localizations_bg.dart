// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bulgarian (`bg`).
class AppLocalizationsBg extends AppLocalizations {
  AppLocalizationsBg([String locale = 'bg']) : super(locale);

  @override
  String get widgetSettings => 'Настройки на уиджета';

  @override
  String get currentLocation => 'Текущо местоположение';

  @override
  String get addCity => 'Добави град';

  @override
  String get editLocations => 'Редактиране на локации';

  @override
  String get myLocations => 'Моите местоположения';

  @override
  String get settings => 'Настройки';

  @override
  String get noLocations => 'Няма избрано местоположение';

  @override
  String get on => 'Вкл';

  @override
  String get off => 'Изкл';

  @override
  String deleteLocation(Object name) {
    return 'Изтриване: $name';
  }

  @override
  String get searchHint => 'Въведете град или пощ.код';

  @override
  String get noConnection => 'Няма връзка';

  @override
  String get close => 'Затвори';

  @override
  String get done => 'Готово';

  @override
  String get retry => 'Повторен опит';

  @override
  String get menu => 'Меню';

  @override
  String get tools => 'Инструменти';

  @override
  String get lowAccuracy => 'Ниско ниво на точност за местоположение';

  @override
  String get locationServicesOff =>
      'Услугите за местоположения са дезактивирани';

  @override
  String get locationRationale =>
      'Времето иска достъп до местоположението на вашето устройство, за да ви предостави местната прогноза';

  @override
  String get enableLocation => 'Включване на местоположението';

  @override
  String get allow => 'Позволяване на достъп';

  @override
  String get removeCurrentLocation => 'Премахване на текущото местоположение';

  @override
  String temperatureLabel(Object temp) {
    return 'Текуща температура: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Макс. днес: $high, Мин. днес: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Охлаждане от вятъра $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, източник: ';
  }

  @override
  String get poweredByOpenMeteo => 'Метеорологични данни: Open-Meteo';

  @override
  String get forecast => 'Прогноза';

  @override
  String get forecastHeading => 'Заглавие на прогнозата';

  @override
  String get fiveDays => '5 д';

  @override
  String get tenDays => '10 д';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. най-висока: $high. най-ниска: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. най-висока: $high. най-ниска: $low Вероятност за валежи: $pop процента';
  }

  @override
  String get details => 'Подробности';

  @override
  String get feelsLike => 'Усеща се като';

  @override
  String get humidity => 'Влажност';

  @override
  String get visibility => 'Видимост';

  @override
  String get uvIndex => 'UV индекс';

  @override
  String get airQuality => 'Качество на въздуха';

  @override
  String get uvLow => 'Нисък';

  @override
  String get uvModerate => 'Умерен';

  @override
  String get uvHigh => 'Висок';

  @override
  String get uvVeryHigh => 'Много висок';

  @override
  String get uvExtreme => 'Краен';

  @override
  String get aqiGood => 'Добро';

  @override
  String get aqiFair => 'Задоволително';

  @override
  String get aqiModerate => 'Умерено';

  @override
  String get aqiPoor => 'Лошо';

  @override
  String get aqiVeryPoor => 'Много лошо';

  @override
  String get aqiExtremelyPoor => 'Изключително лошо';

  @override
  String todayForecast(Object text) {
    return 'Днес - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Довечера - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'максимална температура $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Минимална температура $temp';
  }

  @override
  String get summaryWindLight => 'Слаб, променлив вятър.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Вятър от $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Вятър $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Вероятност за валежи $pop%.';
  }

  @override
  String get precipitation => 'Валежи';

  @override
  String get morning => 'Сутрин';

  @override
  String get afternoon => 'Следобед';

  @override
  String get evening => 'Вечер';

  @override
  String get night => 'Нощ';

  @override
  String get precipNext2h => 'Валежи през следващите 2 часа:';

  @override
  String get windPressure => 'Вятър и налягане';

  @override
  String get wind => 'Вятър';

  @override
  String get pressure => 'Барометър';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Вятър: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Барометър: $value $unit.';
  }

  @override
  String get sunMoon => 'Слънце и луна';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Изгрев: $rise. Залез: $set';
  }

  @override
  String get moonPhase0 => 'Новолуние';

  @override
  String get moonPhase1 => 'Растящ сърп';

  @override
  String get moonPhase2 => 'Първа четвърт';

  @override
  String get moonPhase3 => 'Растяща луна';

  @override
  String get moonPhase4 => 'Пълнолуние';

  @override
  String get moonPhase5 => 'Намаляваща луна';

  @override
  String get moonPhase6 => 'Последна четвърт';

  @override
  String get moonPhase7 => 'Намаляващ сърп';

  @override
  String get map => 'Карта';

  @override
  String get mapHeading => 'Заглавие „Карта“';

  @override
  String get radar => 'Радар';

  @override
  String get satellite => 'Сателит';

  @override
  String get openFullMap => 'Отваряне на картата на цял екран';

  @override
  String get radarScale => 'Скала на валежите от 1 до 12 милиметра на час';

  @override
  String alertsTitle(Object place) {
    return 'Предупреждения – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Източник: $source';
  }

  @override
  String get loadError =>
      'Времето не може да бъде заредено.\nПроверете връзката с интернет.';

  @override
  String get openPhotoPage => 'Отваряне на страницата на снимката';

  @override
  String get openOpenMeteo => 'Отваряне на сайта на Open-Meteo';

  @override
  String get tempUnit => 'Единици';

  @override
  String get cellularLimits => 'Ограничения на мобилни данни';

  @override
  String get version => 'Версия';

  @override
  String get dataWifiOnly => 'Само Wi-Fi – без мобилни данни';

  @override
  String dataPerDay(Object mb) {
    return '$mb МБ на ден';
  }

  @override
  String get dataUnlimited => 'Неограничени мобилни данни';

  @override
  String get cellularLimitsInfo =>
      'Ограничава изтеглянето на фонови снимки през мобилни данни.';

  @override
  String get credits =>
      'Метеорологични данни: Open-Meteo.com (CC BY 4.0). Предупреждения: MeteoAlarm / NWS. Карти: © OpenStreetMap, радар: RainViewer, облаци: EUMETSAT. Снимки: Flickr, Openverse, Wikimedia Commons — правата принадлежат на авторите.';

  @override
  String get showPhoto => 'Показване на снимка';

  @override
  String get showBackground => 'Показвай фон';

  @override
  String get showHighLow => 'Показване на макс./мин. температура';

  @override
  String get location => 'Местоположение';

  @override
  String get openAppAddPlace => 'Отворете приложението и добавете място.';

  @override
  String get createWidget => 'Създайте на уиджет';

  @override
  String get noWidgets => 'Добавете на началния си екран уиджет за времето';

  @override
  String get widgetClock => 'Pogoda с часовник';

  @override
  String get widgetEmpty => 'Отворете приложението Pogoda';

  @override
  String get condSunny => 'Слънчево';

  @override
  String get condClear => 'Ясно';

  @override
  String get condMostlySunny => 'Предимно слънчево';

  @override
  String get condMostlyClear => 'Предимно ясно';

  @override
  String get condPartlyCloudy => 'Разкъсана облачност';

  @override
  String get condCloudy => 'Облачно';

  @override
  String get condFog => 'Мъгла';

  @override
  String get condRime => 'Скреж';

  @override
  String get condLightDrizzle => 'Слаб ръмеж';

  @override
  String get condDrizzle => 'Ръмеж';

  @override
  String get condDenseDrizzle => 'Силен ръмеж';

  @override
  String get condFreezingDrizzle => 'Леден ръмеж';

  @override
  String get condLightRain => 'Слаб дъжд';

  @override
  String get condRain => 'Дъжд';

  @override
  String get condHeavyRain => 'Силен дъжд';

  @override
  String get condFreezingRain => 'Леден дъжд';

  @override
  String get condLightSnow => 'Слаб сняг';

  @override
  String get condSnow => 'Сняг';

  @override
  String get condHeavySnow => 'Обилен снеговалеж';

  @override
  String get condSnowGrains => 'Снежни зърна';

  @override
  String get condLightShowers => 'Валежи на места';

  @override
  String get condShowers => 'Превалявания';

  @override
  String get condViolentShowers => 'Силни превалявания';

  @override
  String get condLightSnowShowers => 'Снеговалежи на места';

  @override
  String get condSnowShowers => 'Снеговалежи';

  @override
  String get condThunder => 'Гръмотевични бури';

  @override
  String get condThunderHail => 'Гръмотевична буря с градушка';

  @override
  String get sumSunny => 'Слънчево';

  @override
  String get sumMostlySunny => 'Предимно слънчево';

  @override
  String get sumMostlyClear => 'Предимно ясно';

  @override
  String get sumPartlyCloudy => 'Разкъсана облачност';
}
