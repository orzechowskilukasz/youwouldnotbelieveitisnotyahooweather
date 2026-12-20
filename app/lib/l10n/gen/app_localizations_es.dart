// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get widgetSettings => 'Configuración del widget';

  @override
  String get currentLocation => 'Ubicación actual';

  @override
  String get addCity => 'Añadir ciudad';

  @override
  String get editLocations => 'Modificar ubicaciones';

  @override
  String get myLocations => 'Mis ubicaciones';

  @override
  String get settings => 'Configuración';

  @override
  String get noLocations => 'No se seleccionaron lugares';

  @override
  String get on => 'Activado';

  @override
  String get off => 'Desactivado';

  @override
  String deleteLocation(Object name) {
    return 'Eliminar: $name';
  }

  @override
  String get searchHint => 'Ingresa ciudad o CP';

  @override
  String get noConnection => 'Sin conexión';

  @override
  String get close => 'Cerrar';

  @override
  String get done => 'Listo';

  @override
  String get retry => 'Intentar de nuevo';

  @override
  String get menu => 'Menú';

  @override
  String get tools => 'Herramientas';

  @override
  String get lowAccuracy => 'Precisión de ubicación baja';

  @override
  String get locationServicesOff =>
      'Los servicios de ubicación están deshabilitados';

  @override
  String get locationRationale =>
      'Clima necesita acceder a la ubicación de tu dispositivo para poder proporcionarte el pronóstico local';

  @override
  String get enableLocation => 'Activar ubicación';

  @override
  String get allow => 'Permitir acceso';

  @override
  String get removeCurrentLocation => 'Eliminar ubicación actual';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura actual: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Máxima para hoy: $high, Mínima para hoy: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Sensación térmica $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, fuente: ';
  }

  @override
  String get poweredByOpenMeteo => 'Datos meteorológicos: Open-Meteo';

  @override
  String get forecast => 'Pronóstico';

  @override
  String get forecastHeading => 'Título del pronóstico';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Máx.: $high. Mín.: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Máx.: $high. Mín: $low. Probabilidad de precipitaciones: $pop porciento';
  }

  @override
  String get details => 'Detalles';

  @override
  String get feelsLike => 'Sensación térmica';

  @override
  String get humidity => 'Humedad';

  @override
  String get visibility => 'Visibilidad';

  @override
  String get uvIndex => 'Índice UV';

  @override
  String get airQuality => 'Calidad del aire';

  @override
  String get uvLow => 'bajo';

  @override
  String get uvModerate => 'moderado';

  @override
  String get uvHigh => 'alto';

  @override
  String get uvVeryHigh => 'muy alto';

  @override
  String get uvExtreme => 'extremo';

  @override
  String get aqiGood => 'Buena';

  @override
  String get aqiFair => 'Aceptable';

  @override
  String get aqiModerate => 'Moderada';

  @override
  String get aqiPoor => 'Mala';

  @override
  String get aqiVeryPoor => 'Muy mala';

  @override
  String get aqiExtremelyPoor => 'Extremadamente mala';

  @override
  String todayForecast(Object text) {
    return 'Hoy - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Esta noche - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'máxima de $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Mínima de $temp';
  }

  @override
  String get summaryWindLight => 'Viento flojo y variable.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Viento del $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Viento de $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilidad de precipitación del $pop %.';
  }

  @override
  String get precipitation => 'Precipitaciones';

  @override
  String get morning => 'Mañana';

  @override
  String get afternoon => 'Tarde';

  @override
  String get evening => 'Anochecer';

  @override
  String get night => 'Noche';

  @override
  String get precipNext2h => 'Precipitación en las próximas 2 horas:';

  @override
  String get windPressure => 'Viento y presión';

  @override
  String get wind => 'Viento';

  @override
  String get pressure => 'Barómetro';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Viento: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barómetro: $value $unit.';
  }

  @override
  String get sunMoon => 'Sol y luna';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Amanecer: $rise. Sunset: $set';
  }

  @override
  String get moonPhase0 => 'Luna nueva';

  @override
  String get moonPhase1 => 'Luna creciente';

  @override
  String get moonPhase2 => 'Primer cuarto';

  @override
  String get moonPhase3 => 'Luna gibosa creciente';

  @override
  String get moonPhase4 => 'Luna llena';

  @override
  String get moonPhase5 => 'Luna gibosa menguante';

  @override
  String get moonPhase6 => 'Tercer cuarto';

  @override
  String get moonPhase7 => 'Cuarto menguante';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Título del mapa';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satélite';

  @override
  String get openFullMap => 'Abrir el mapa a pantalla completa';

  @override
  String get radarScale =>
      'Escala de precipitación de 1 a 12 milímetros por hora';

  @override
  String alertsTitle(Object place) {
    return 'Alertas – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Fuente: $source';
  }

  @override
  String get loadError =>
      'No se puede obtener el tiempo.\nComprueba tu conexión a internet.';

  @override
  String get openPhotoPage => 'Abrir la página de la foto';

  @override
  String get openOpenMeteo => 'Abrir el sitio web de Open-Meteo';

  @override
  String get tempUnit => 'Unidades';

  @override
  String get cellularLimits => 'Límites de carga de datos';

  @override
  String get version => 'Versión';

  @override
  String get dataWifiOnly => 'Solo con wifi, sin datos móviles';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB por día';
  }

  @override
  String get dataUnlimited => 'Datos móviles ilimitados';

  @override
  String get cellularLimitsInfo =>
      'Limita la descarga de fotos de fondo con datos móviles.';

  @override
  String get credits =>
      'Datos meteorológicos: Open-Meteo.com (CC BY 4.0). Avisos: MeteoAlarm / NWS. Mapas: © OpenStreetMap, radar: RainViewer, nubes: EUMETSAT. Fotos: Flickr, Openverse, Wikimedia Commons — los derechos pertenecen a sus autores.';

  @override
  String get showPhoto => 'Mostrar foto';

  @override
  String get showBackground => 'Mostrar fondo';

  @override
  String get showHighLow => 'Mostrar temperatura máx/min';

  @override
  String get location => 'Ubicación';

  @override
  String get openAppAddPlace => 'Abre la aplicación y añade un lugar.';

  @override
  String get createWidget => 'Crear widget';

  @override
  String get noWidgets => 'Añade un widget de clima en tu pantalla de inicio';

  @override
  String get widgetClock => 'Pogoda con reloj';

  @override
  String get widgetEmpty => 'Abre la aplicación Pogoda';

  @override
  String get condSunny => 'Soleado';

  @override
  String get condClear => 'Despejado';

  @override
  String get condMostlySunny => 'Mayormente soleado';

  @override
  String get condMostlyClear => 'Mayormente despejado';

  @override
  String get condPartlyCloudy => 'Parcialmente nublado';

  @override
  String get condCloudy => 'Nublado';

  @override
  String get condFog => 'Niebla';

  @override
  String get condRime => 'Niebla helada';

  @override
  String get condLightDrizzle => 'Llovizna débil';

  @override
  String get condDrizzle => 'Llovizna';

  @override
  String get condDenseDrizzle => 'Llovizna intensa';

  @override
  String get condFreezingDrizzle => 'Llovizna helada';

  @override
  String get condLightRain => 'Lluvia débil';

  @override
  String get condRain => 'Lluvia';

  @override
  String get condHeavyRain => 'Lluvia fuerte';

  @override
  String get condFreezingRain => 'Lluvia helada';

  @override
  String get condLightSnow => 'Nevada débil';

  @override
  String get condSnow => 'Nieve';

  @override
  String get condHeavySnow => 'Nevada fuerte';

  @override
  String get condSnowGrains => 'Cinarra';

  @override
  String get condLightShowers => 'Lluvias dispersas';

  @override
  String get condShowers => 'Chubascos';

  @override
  String get condViolentShowers => 'Chubascos violentos';

  @override
  String get condLightSnowShowers => 'Nevadas dispersas';

  @override
  String get condSnowShowers => 'Nevadas';

  @override
  String get condThunder => 'Tormentas eléctricas';

  @override
  String get condThunderHail => 'Tormenta con granizo';

  @override
  String get sumSunny => 'Soleado';

  @override
  String get sumMostlySunny => 'Mayormente soleado';

  @override
  String get sumMostlyClear => 'Mayormente despejado';

  @override
  String get sumPartlyCloudy => 'Parcialmente nublado';
}

/// The translations for Spanish Castilian, as used in Spain (`es_ES`).
class AppLocalizationsEsEs extends AppLocalizationsEs {
  AppLocalizationsEsEs() : super('es_ES');

  @override
  String get editLocations => 'Editar ubicaciones';

  @override
  String get settings => 'Ajustes';

  @override
  String get noLocations => 'No hay ubicaciones seleccionadas';

  @override
  String get searchHint => 'Introduce la ciudad o el código postal';

  @override
  String get retry => 'Volver a intentar';

  @override
  String get locationServicesOff =>
      'Los servicios de localización están desactivados';

  @override
  String get locationRationale =>
      'Tiempo necesita acceder a la ubicación de tu dispositivo para ofrecerte la previsión local';

  @override
  String highLowLabel(Object high, Object low) {
    return 'Máxima de hoy: $high, Mínima de hoy: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Sensación de frío $temp';
  }

  @override
  String get forecast => 'Previsión';

  @override
  String get forecastHeading => 'Título de previsión';

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Máx.: $high. Mín.: $low. Probabilidad de precipitación: $pop por ciento';
  }

  @override
  String get uvLow => 'Bajo';

  @override
  String get uvModerate => 'Moderado';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Muy alto';

  @override
  String get uvExtreme => 'Extremo';

  @override
  String todayForecast(Object text) {
    return 'Hoy: $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Esta noche: $text';
  }

  @override
  String get windPressure => 'Viento y presión atmosférica';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Salida de sol: $rise. Puesta de sol: $set';
  }

  @override
  String get mapHeading => 'Título de mapa';

  @override
  String get cellularLimits => 'Límites de datos móviles';

  @override
  String get dataWifiOnly => 'Solo Wi-Fi - Sin datos móviles';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB al día';
  }

  @override
  String get showHighLow => 'Mostrar temperatura máx./mín.';

  @override
  String get noWidgets => 'Añade un widget del tiempo en tu pantalla de inicio';

  @override
  String get condMostlySunny => 'Principalmente soleado';

  @override
  String get condMostlyClear => 'Principalmente despejado';

  @override
  String get condPartlyCloudy => 'Parcialmente nuboso';

  @override
  String get condHeavySnow => 'Fuerte nevada';

  @override
  String get condLightShowers => 'Llovizna dispersa';

  @override
  String get condShowers => 'Llovizna';

  @override
  String get sumMostlySunny => 'Principalmente soleado';

  @override
  String get sumMostlyClear => 'Principalmente despejado';

  @override
  String get sumPartlyCloudy => 'Parcialmente nuboso';
}
