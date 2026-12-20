// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get widgetSettings => 'Подешавања виџета';

  @override
  String get currentLocation => 'Тренутна локација';

  @override
  String get addCity => 'Додај град';

  @override
  String get editLocations => 'Уреди локације';

  @override
  String get myLocations => 'Моје локације';

  @override
  String get settings => 'Поставке';

  @override
  String get noLocations => 'Није изабрана локација';

  @override
  String get on => 'Укључено';

  @override
  String get off => 'Искључено';

  @override
  String deleteLocation(Object name) {
    return 'Избриши: $name';
  }

  @override
  String get searchHint => 'Унеси град или пошт. број';

  @override
  String get noConnection => 'Веза није успостављена';

  @override
  String get close => 'Затвори';

  @override
  String get done => 'Заврши';

  @override
  String get retry => 'Покушај поново';

  @override
  String get menu => 'Мени';

  @override
  String get tools => 'Алатке';

  @override
  String get lowAccuracy => 'Ниска прецизност локације';

  @override
  String get locationServicesOff => 'Услуге локација су онемогућене';

  @override
  String get locationRationale =>
      'Апликација „Време“ треба да приступи локацији уређаја да би обезбедила локалну прогнозу';

  @override
  String get enableLocation => 'Укључи локације';

  @override
  String get allow => 'Дозволи приступ';

  @override
  String get removeCurrentLocation => 'Уклони тренутну локацију';

  @override
  String temperatureLabel(Object temp) {
    return 'Тренутна температура: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Данашња максимална: $high, Данашња минимална: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Индекс хлађења $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, извор: ';
  }

  @override
  String get poweredByOpenMeteo => 'Метеоролошки подаци: Open-Meteo';

  @override
  String get forecast => 'Прогноза';

  @override
  String get forecastHeading => 'Наслов прогнозе';

  @override
  String get fiveDays => '5 д';

  @override
  String get tenDays => '10 д';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Максимална: $high. Минимална: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Максимална: $high. Минимална: $low. Вероватноћа падавина: $pop одсто';
  }

  @override
  String get details => 'Сазнајте више';

  @override
  String get feelsLike => 'Oсећај';

  @override
  String get humidity => 'Влажност';

  @override
  String get visibility => 'Видљивост';

  @override
  String get uvIndex => 'Индекс UV зрачења';

  @override
  String get airQuality => 'Квалитет ваздуха';

  @override
  String get uvLow => 'Низак';

  @override
  String get uvModerate => 'Средњи';

  @override
  String get uvHigh => 'Висок';

  @override
  String get uvVeryHigh => 'Врло висок';

  @override
  String get uvExtreme => 'Екстремно';

  @override
  String get aqiGood => 'Добар';

  @override
  String get aqiFair => 'Прихватљив';

  @override
  String get aqiModerate => 'Умерен';

  @override
  String get aqiPoor => 'Лош';

  @override
  String get aqiVeryPoor => 'Веома лош';

  @override
  String get aqiExtremelyPoor => 'Изузетно лош';

  @override
  String todayForecast(Object text) {
    return 'Данас - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Вечерас - $text';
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
  String get summaryWindLight => 'Слаб, променљив ветар.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Ветар из правца $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Ветар $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Вероватноћа падавина $pop%.';
  }

  @override
  String get precipitation => 'Падавине';

  @override
  String get morning => 'Јутро';

  @override
  String get afternoon => 'Поподне';

  @override
  String get evening => 'Вече';

  @override
  String get night => 'Ноћ';

  @override
  String get precipNext2h => 'Падавине у наредна 2 сата:';

  @override
  String get windPressure => 'Ветар и притисак';

  @override
  String get wind => 'Ветар';

  @override
  String get pressure => 'Барометар';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Ветар: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Барометар: $value $unit.';
  }

  @override
  String get sunMoon => 'Сунце и месец';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Излазак сунца: $rise. Залазак сунца: $set';
  }

  @override
  String get moonPhase0 => 'Млад месец';

  @override
  String get moonPhase1 => 'Прва четвртина';

  @override
  String get moonPhase2 => 'Прва четврт';

  @override
  String get moonPhase3 => 'Друга четвртина';

  @override
  String get moonPhase4 => 'Пун месец';

  @override
  String get moonPhase5 => 'Трећа четвртина';

  @override
  String get moonPhase6 => 'Трећа четврт';

  @override
  String get moonPhase7 => 'Последња четвртина';

  @override
  String get map => 'Карта';

  @override
  String get mapHeading => 'Наслов мапе';

  @override
  String get radar => 'Радар';

  @override
  String get satellite => 'Сателит';

  @override
  String get openFullMap => 'Отвори мапу преко целог екрана';

  @override
  String get radarScale => 'Скала падавина од 1 до 12 милиметара на сат';

  @override
  String alertsTitle(Object place) {
    return 'Обавештења – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Извор: $source';
  }

  @override
  String get loadError =>
      'Није могуће преузети временску прогнозу.\nПроверите интернет везу.';

  @override
  String get openPhotoPage => 'Отвори страницу фотографије';

  @override
  String get openOpenMeteo => 'Отвори сајт Open-Meteo';

  @override
  String get tempUnit => 'Јединице';

  @override
  String get cellularLimits => 'Ограничење мобилних података';

  @override
  String get version => 'Верзија';

  @override
  String get dataWifiOnly => 'Само Wi-Fi - Без преноса података';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB дневно';
  }

  @override
  String get dataUnlimited => 'Неограничена количина мобилних података';

  @override
  String get cellularLimitsInfo =>
      'Ограничава преузимање позадинских фотографија преко мобилних података.';

  @override
  String get credits =>
      'Метеоролошки подаци: Open-Meteo.com (CC BY 4.0). Упозорења: MeteoAlarm / NWS. Мапе: © OpenStreetMap, радар: RainViewer, облаци: EUMETSAT. Фотографије: Flickr, Openverse, Wikimedia Commons — права припадају ауторима.';

  @override
  String get showPhoto => 'Прикажи фотографију';

  @override
  String get showBackground => 'Прикажи позадину';

  @override
  String get showHighLow => 'Прикажи макс/мин температуру';

  @override
  String get location => 'Локација';

  @override
  String get openAppAddPlace => 'Отворите апликацију и додајте место.';

  @override
  String get createWidget => 'Креирај виџет';

  @override
  String get noWidgets => 'Додај виџет за временску прогнозу на почетни екран';

  @override
  String get widgetClock => 'Pogoda са сатом';

  @override
  String get widgetEmpty => 'Отворите апликацију Pogoda';

  @override
  String get condSunny => 'Сунчано';

  @override
  String get condClear => 'Ведро';

  @override
  String get condMostlySunny => 'Претежно сунчано';

  @override
  String get condMostlyClear => 'Претежно ведро';

  @override
  String get condPartlyCloudy => 'Местимично облачно';

  @override
  String get condCloudy => 'Облачно';

  @override
  String get condFog => 'Магла';

  @override
  String get condRime => 'Ледена магла';

  @override
  String get condLightDrizzle => 'Слаба росуља';

  @override
  String get condDrizzle => 'Росуља';

  @override
  String get condDenseDrizzle => 'Густа росуља';

  @override
  String get condFreezingDrizzle => 'Ледена ситна киша';

  @override
  String get condLightRain => 'Слаба киша';

  @override
  String get condRain => 'Киша';

  @override
  String get condHeavyRain => 'Пљускови';

  @override
  String get condFreezingRain => 'Ледена киша';

  @override
  String get condLightSnow => 'Слаб снег';

  @override
  String get condSnow => 'Снег';

  @override
  String get condHeavySnow => 'Густ снег';

  @override
  String get condSnowGrains => 'Снежна зрна';

  @override
  String get condLightShowers => 'Местимични пљускови';

  @override
  String get condShowers => 'Пљускови';

  @override
  String get condViolentShowers => 'Јаки пљускови';

  @override
  String get condLightSnowShowers => 'Местимичне снежне падавине';

  @override
  String get condSnowShowers => 'Снежне падавине';

  @override
  String get condThunder => 'Олује с грмљавином';

  @override
  String get condThunderHail => 'Грмљавина са градом';

  @override
  String get sumSunny => 'Сунчано';

  @override
  String get sumMostlySunny => 'Претежно сунчано';

  @override
  String get sumMostlyClear => 'Претежно ведро';

  @override
  String get sumPartlyCloudy => 'Местимично облачно';
}
