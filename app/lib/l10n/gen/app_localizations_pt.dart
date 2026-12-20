// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get widgetSettings => 'Configurações do widget';

  @override
  String get currentLocation => 'Localização atual';

  @override
  String get addCity => 'Adicionar cidade';

  @override
  String get editLocations => 'Editar locais';

  @override
  String get myLocations => 'Meus locais';

  @override
  String get settings => 'Configurações';

  @override
  String get noLocations => 'Nenhum local selecionado';

  @override
  String get on => 'Ativado';

  @override
  String get off => 'Desativado';

  @override
  String deleteLocation(Object name) {
    return 'Apagar: $name';
  }

  @override
  String get searchHint => 'Insira a cidade ou CEP';

  @override
  String get noConnection => 'Sem conexão';

  @override
  String get close => 'Fechar';

  @override
  String get done => 'Concluído';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Ferramentas';

  @override
  String get lowAccuracy => 'Localização imprecisa';

  @override
  String get locationServicesOff =>
      'Os Serviços de Localização estão desativados';

  @override
  String get locationRationale =>
      'O Pogoda precisa de acesso à localização do seu dispositivo para fornecer a previsão local';

  @override
  String get enableLocation => 'Ativar a localização';

  @override
  String get allow => 'Permitir acesso';

  @override
  String get removeCurrentLocation => 'Remover localização atual';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura atual: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Máxima de hoje: $high, Mínima de hoje: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Sensação térmica de $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, fonte: ';
  }

  @override
  String get poweredByOpenMeteo => 'Dados meteorológicos: Open-Meteo';

  @override
  String get forecast => 'Previsão do tempo';

  @override
  String get forecastHeading => 'Cabeçalho de previsão';

  @override
  String get fiveDays => '5 d';

  @override
  String get tenDays => '10 d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Máxima: $high. Mínima: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Máxima: $high. Mínima: $low. Probabilidade de precipitação: $pop por cento';
  }

  @override
  String get details => 'Detalhes';

  @override
  String get feelsLike => 'Sensação térmica';

  @override
  String get humidity => 'Umidade';

  @override
  String get visibility => 'Visibilidade';

  @override
  String get uvIndex => 'Índice UV';

  @override
  String get airQuality => 'Qualidade do ar';

  @override
  String get uvLow => 'Baixo';

  @override
  String get uvModerate => 'Moderado';

  @override
  String get uvHigh => 'Alto';

  @override
  String get uvVeryHigh => 'Muito alto';

  @override
  String get uvExtreme => 'Extremo';

  @override
  String get aqiGood => 'Boa';

  @override
  String get aqiFair => 'Razoável';

  @override
  String get aqiModerate => 'Moderada';

  @override
  String get aqiPoor => 'Fraca';

  @override
  String get aqiVeryPoor => 'Muito fraca';

  @override
  String get aqiExtremelyPoor => 'Extremamente fraca';

  @override
  String todayForecast(Object text) {
    return 'Hoje - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Hoje à noite - $text';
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
  String get summaryWindLight => 'Vento fraco e variável.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vento de $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vento de $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilidade de precipitação de $pop%.';
  }

  @override
  String get precipitation => 'Precipitação';

  @override
  String get morning => 'Manhã';

  @override
  String get afternoon => 'Tarde';

  @override
  String get evening => 'Entardecer';

  @override
  String get night => 'Noite';

  @override
  String get precipNext2h => 'Precipitação nas próximas 2 horas:';

  @override
  String get windPressure => 'Vento e Pressão';

  @override
  String get wind => 'Vento';

  @override
  String get pressure => 'Barômetro';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vento: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barômetro: $value $unit.';
  }

  @override
  String get sunMoon => 'Sol e Lua';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Nascer do sol: $rise. Pôr do sol: $set';
  }

  @override
  String get moonPhase0 => 'Lua nova';

  @override
  String get moonPhase1 => 'Lua crescente';

  @override
  String get moonPhase2 => 'Quarto crescente';

  @override
  String get moonPhase3 => 'Lua gibosa';

  @override
  String get moonPhase4 => 'Lua cheia';

  @override
  String get moonPhase5 => 'Lua balsâmica';

  @override
  String get moonPhase6 => 'Quarto minguante';

  @override
  String get moonPhase7 => 'Lua minguante';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Cabeçalho de mapa';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satélite';

  @override
  String get openFullMap => 'Abrir o mapa em tela cheia';

  @override
  String get radarScale =>
      'Escala de precipitação de 1 a 12 milímetros por hora';

  @override
  String alertsTitle(Object place) {
    return 'Alertas – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Fonte: $source';
  }

  @override
  String get loadError =>
      'Não foi possível obter o tempo.\nVerifique sua conexão com a internet.';

  @override
  String get openPhotoPage => 'Abrir a página da foto';

  @override
  String get openOpenMeteo => 'Abrir o site da Open-Meteo';

  @override
  String get tempUnit => 'Unidades';

  @override
  String get cellularLimits => 'Limites de dados de celular';

  @override
  String get version => 'Versão';

  @override
  String get dataWifiOnly => 'Somente Wi-Fi - Sem dados celulares';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB por dia';
  }

  @override
  String get dataUnlimited => 'Dados celulares ilimitados';

  @override
  String get cellularLimitsInfo =>
      'Limita o download de fotos de fundo pela rede móvel.';

  @override
  String get credits =>
      'Dados meteorológicos: Open-Meteo.com (CC BY 4.0). Alertas: MeteoAlarm / NWS. Mapas: © OpenStreetMap, radar: RainViewer, nuvens: EUMETSAT. Fotos: Flickr, Openverse, Wikimedia Commons — direitos dos respectivos autores.';

  @override
  String get showPhoto => 'Mostrar foto';

  @override
  String get showBackground => 'Exibir fundo';

  @override
  String get showHighLow => 'Exibir temperaturas máx./mín.';

  @override
  String get location => 'Local';

  @override
  String get openAppAddPlace => 'Abra o app e adicione um local.';

  @override
  String get createWidget => 'Criar widget';

  @override
  String get noWidgets => 'Adicione o widget de tempo à sua tela inicial';

  @override
  String get widgetClock => 'Pogoda com relógio';

  @override
  String get widgetEmpty => 'Abra o app Pogoda';

  @override
  String get condSunny => 'Ensolarado';

  @override
  String get condClear => 'Limpo';

  @override
  String get condMostlySunny => 'Predominantemente ensolarado';

  @override
  String get condMostlyClear => 'Predominantemente limpo';

  @override
  String get condPartlyCloudy => 'Parcialmente nublado';

  @override
  String get condCloudy => 'Nublado';

  @override
  String get condFog => 'Névoa';

  @override
  String get condRime => 'Nevoeiro gelado';

  @override
  String get condLightDrizzle => 'Garoa fraca';

  @override
  String get condDrizzle => 'Chuvisco';

  @override
  String get condDenseDrizzle => 'Garoa intensa';

  @override
  String get condFreezingDrizzle => 'Chuvisco congelante';

  @override
  String get condLightRain => 'Chuva fraca';

  @override
  String get condRain => 'Chuva';

  @override
  String get condHeavyRain => 'Chuva torrencial';

  @override
  String get condFreezingRain => 'Chuva congelante';

  @override
  String get condLightSnow => 'Neve fraca';

  @override
  String get condSnow => 'Neve';

  @override
  String get condHeavySnow => 'Tempestade de neve';

  @override
  String get condSnowGrains => 'Grãos de neve';

  @override
  String get condLightShowers => 'Pancadas esparsas de chuva';

  @override
  String get condShowers => 'Pancadas de chuva';

  @override
  String get condViolentShowers => 'Pancadas fortes';

  @override
  String get condLightSnowShowers => 'Pancadas esparsas de chuva com neve';

  @override
  String get condSnowShowers => 'Pancadas de chuva com neve';

  @override
  String get condThunder => 'Tempestades';

  @override
  String get condThunderHail => 'Trovoada com granizo';

  @override
  String get sumSunny => 'Ensolarado';

  @override
  String get sumMostlySunny => 'Predominantemente ensolarado';

  @override
  String get sumMostlyClear => 'Predominantemente limpo';

  @override
  String get sumPartlyCloudy => 'Parcialmente nublado';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get widgetSettings => 'Definições de widget';

  @override
  String get editLocations => 'Editar localizações';

  @override
  String get myLocations => 'As minhas localizações';

  @override
  String get settings => 'Definições';

  @override
  String get noLocations => 'Nenhuma localização selecionada';

  @override
  String get on => 'Ativada';

  @override
  String get off => 'Desativada';

  @override
  String deleteLocation(Object name) {
    return 'Eliminar: $name';
  }

  @override
  String get searchHint => 'Introduza a cidade ou o código postal';

  @override
  String get noConnection => 'Sem ligação';

  @override
  String get lowAccuracy => 'Baixa precisão de localização';

  @override
  String get locationServicesOff =>
      'Os serviços de localização estão desativados';

  @override
  String get locationRationale =>
      'O Pogoda precisa de aceder à localização do dispositivo para fornecer a previsão local';

  @override
  String highLowLabel(Object high, Object low) {
    return 'Máxima para hoje: $high, Mínima para hoje: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Arrefecimento pelo vento $temp';
  }

  @override
  String get forecast => 'Previsão';

  @override
  String get humidity => 'Humidade';

  @override
  String get uvVeryHigh => 'Muito Alto';

  @override
  String todayForecast(Object text) {
    return 'Hoje – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Esta noite – $text';
  }

  @override
  String get evening => 'Anoitecer';

  @override
  String get windPressure => 'Vento e pressão';

  @override
  String get pressure => 'Barómetro';

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barómetro: $value $unit.';
  }

  @override
  String sunLabel(Object rise, Object set) {
    return 'Nascer do Sol: $rise. Pôr do Sol: $set';
  }

  @override
  String get cellularLimits => 'Limites dos dados móveis';

  @override
  String get dataWifiOnly => 'Apenas Wi-Fi – Sem dados móveis';

  @override
  String get dataUnlimited => 'Dados móveis ilimitados';

  @override
  String get showBackground => 'Mostrar fundo';

  @override
  String get showHighLow => 'Mostrar temperatura máx./min.';

  @override
  String get location => 'Localização';

  @override
  String get createWidget => 'Criar Widget';

  @override
  String get noWidgets => 'Adicionar um widget do tempo ao ecrã inicial';

  @override
  String get condDrizzle => 'Chuviscos';

  @override
  String get condFreezingDrizzle => 'Chuviscos gelados';

  @override
  String get condFreezingRain => 'Chuva gelada';

  @override
  String get condLightShowers => 'Aguaceiros dispersos';

  @override
  String get condShowers => 'Aguaceiros';

  @override
  String get condLightSnowShowers => 'Aguaceiros de neve dispersos';

  @override
  String get condSnowShowers => 'Aguaceiros de neve';
}
