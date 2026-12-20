// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get widgetSettings => 'Налаштування віджета';

  @override
  String get currentLocation => 'Поточне місце';

  @override
  String get addCity => 'Додати місто';

  @override
  String get editLocations => 'Змінити місця';

  @override
  String get myLocations => 'Мої місця';

  @override
  String get settings => 'Настройки';

  @override
  String get noLocations => 'Місце не вибрано';

  @override
  String get on => 'Увімк.';

  @override
  String get off => 'Вимк.';

  @override
  String deleteLocation(Object name) {
    return 'Видалити: $name';
  }

  @override
  String get searchHint => 'Місто або поштовий індекс';

  @override
  String get noConnection => 'Підключення відсутнє';

  @override
  String get close => 'Закрити';

  @override
  String get done => 'Виконано';

  @override
  String get retry => 'Повторити';

  @override
  String get menu => 'Меню';

  @override
  String get tools => 'Інструменти';

  @override
  String get lowAccuracy => 'Низька точність визначення розташування';

  @override
  String get locationServicesOff => 'Служби визначення розташування вимкнуто';

  @override
  String get locationRationale =>
      'Для надання актуального прогнозу службі погоди потрібен доступ до відомостей про розташування вашого пристрою';

  @override
  String get enableLocation => 'Увімкнути визначення розташування';

  @override
  String get allow => 'Дозволити доступ';

  @override
  String get removeCurrentLocation =>
      'Видалити відомості про поточне розташування';

  @override
  String temperatureLabel(Object temp) {
    return 'Поточна температура: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Сьогоднішній максимум: $high, Сьогоднішній мінімум: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Температура за відчуттям $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, джерело: ';
  }

  @override
  String get poweredByOpenMeteo => 'Дані про погоду: Open-Meteo';

  @override
  String get forecast => 'Прогноз';

  @override
  String get forecastHeading => 'Заголовок прогнозу';

  @override
  String get fiveDays => '5д.';

  @override
  String get tenDays => '10д.';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Максимум: $high. Мінімум: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Максимум: $high. Мінімум: $low. Ймовірність опадів: $pop відсот.';
  }

  @override
  String get details => 'Докладно';

  @override
  String get feelsLike => 'Відчувається як';

  @override
  String get humidity => 'Вологість';

  @override
  String get visibility => 'Видимість';

  @override
  String get uvIndex => 'Індекс УФ';

  @override
  String get airQuality => 'Якість повітря';

  @override
  String get uvLow => 'Низьке значення';

  @override
  String get uvModerate => 'Помірне значення';

  @override
  String get uvHigh => 'Високе значення';

  @override
  String get uvVeryHigh => 'Дуже високе значення';

  @override
  String get uvExtreme => 'Екстремальне значення';

  @override
  String get aqiGood => 'Добра';

  @override
  String get aqiFair => 'Задовільна';

  @override
  String get aqiModerate => 'Помірна';

  @override
  String get aqiPoor => 'Погана';

  @override
  String get aqiVeryPoor => 'Дуже погана';

  @override
  String get aqiExtremelyPoor => 'Вкрай погана';

  @override
  String todayForecast(Object text) {
    return 'Сьогодні — $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Сьогодні ввечері — $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'максимальна температура $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Мінімальна температура $temp';
  }

  @override
  String get summaryWindLight => 'Слабкий змінний вітер.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Вітер $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Вітер $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Імовірність опадів $pop%.';
  }

  @override
  String get precipitation => 'Опади';

  @override
  String get morning => 'Ранок';

  @override
  String get afternoon => 'День';

  @override
  String get evening => 'Вечір';

  @override
  String get night => 'Ніч';

  @override
  String get precipNext2h => 'Опади протягом найближчих 2 годин:';

  @override
  String get windPressure => 'Вітер і тиск';

  @override
  String get wind => 'Вітер';

  @override
  String get pressure => 'Барометр';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Вітер: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Барометр: $value $unit.';
  }

  @override
  String get sunMoon => 'Сонце й Місяць';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Схід сонця: $rise. Захід сонця: $set';
  }

  @override
  String get moonPhase0 => 'Молодик';

  @override
  String get moonPhase1 => 'Зростаючий серп';

  @override
  String get moonPhase2 => 'Перша чверть';

  @override
  String get moonPhase3 => 'Зростаючий місяць';

  @override
  String get moonPhase4 => 'Повня';

  @override
  String get moonPhase5 => 'Спадний місяць';

  @override
  String get moonPhase6 => 'Остання чверть';

  @override
  String get moonPhase7 => 'Спадний серп';

  @override
  String get map => 'Карта';

  @override
  String get mapHeading => 'Заголовок карти';

  @override
  String get radar => 'Радар';

  @override
  String get satellite => 'Супутник';

  @override
  String get openFullMap => 'Відкрити карту на весь екран';

  @override
  String get radarScale => 'Шкала опадів від 1 до 12 міліметрів на годину';

  @override
  String alertsTitle(Object place) {
    return 'Попередження – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Джерело: $source';
  }

  @override
  String get loadError =>
      'Не вдалося отримати погоду.\nПеревірте підключення до інтернету.';

  @override
  String get openPhotoPage => 'Відкрити сторінку фото';

  @override
  String get openOpenMeteo => 'Відкрити сайт Open-Meteo';

  @override
  String get tempUnit => 'Одиниці';

  @override
  String get cellularLimits => 'Обмеження стільникових даних';

  @override
  String get version => 'Версія';

  @override
  String get dataWifiOnly =>
      'Тільки Wi-Fi (не використовувати стільникові дані)';

  @override
  String dataPerDay(Object mb) {
    return '$mb МБ на день';
  }

  @override
  String get dataUnlimited => 'Необмежені стільникові дані';

  @override
  String get cellularLimitsInfo =>
      'Обмежує завантаження фонових фото через мобільний інтернет.';

  @override
  String get credits =>
      'Дані про погоду: Open-Meteo.com (CC BY 4.0). Попередження: MeteoAlarm / NWS. Карти: © OpenStreetMap, радар: RainViewer, хмари: EUMETSAT. Фото: Flickr, Openverse, Wikimedia Commons — права належать авторам.';

  @override
  String get showPhoto => 'Показувати фото';

  @override
  String get showBackground => 'Показувати тло';

  @override
  String get showHighLow => 'Показувати макс/мін температуру';

  @override
  String get location => 'Розташування';

  @override
  String get openAppAddPlace => 'Відкрийте застосунок і додайте місце.';

  @override
  String get createWidget => 'Створити віджет';

  @override
  String get noWidgets => 'Додайте віджет погоди на головний екран';

  @override
  String get widgetClock => 'Pogoda з годинником';

  @override
  String get widgetEmpty => 'Відкрийте застосунок Pogoda';

  @override
  String get condSunny => 'Сонячно';

  @override
  String get condClear => 'Ясно';

  @override
  String get condMostlySunny => 'Переважно сонячно';

  @override
  String get condMostlyClear => 'Здебільшого безхмарно';

  @override
  String get condPartlyCloudy => 'Частково хмарно';

  @override
  String get condCloudy => 'Хмарно';

  @override
  String get condFog => 'Туман';

  @override
  String get condRime => 'Паморозь';

  @override
  String get condLightDrizzle => 'Слабка мряка';

  @override
  String get condDrizzle => 'Мряка';

  @override
  String get condDenseDrizzle => 'Густа мряка';

  @override
  String get condFreezingDrizzle => 'Ожеледь';

  @override
  String get condLightRain => 'Невеликий дощ';

  @override
  String get condRain => 'Дощ';

  @override
  String get condHeavyRain => 'Сильний дощ';

  @override
  String get condFreezingRain => 'Крижаний дощ';

  @override
  String get condLightSnow => 'Невеликий сніг';

  @override
  String get condSnow => 'Сніг';

  @override
  String get condHeavySnow => 'Сильний снігопад';

  @override
  String get condSnowGrains => 'Снігові зерна';

  @override
  String get condLightShowers => 'Місцями дощі';

  @override
  String get condShowers => 'Зливи';

  @override
  String get condViolentShowers => 'Сильні зливи';

  @override
  String get condLightSnowShowers => 'Місцями снігопади';

  @override
  String get condSnowShowers => 'Снігопади';

  @override
  String get condThunder => 'Грози';

  @override
  String get condThunderHail => 'Гроза з градом';

  @override
  String get sumSunny => 'Сонячно';

  @override
  String get sumMostlySunny => 'Переважно сонячно';

  @override
  String get sumMostlyClear => 'Здебільшого безхмарно';

  @override
  String get sumPartlyCloudy => 'Частково хмарно';
}
