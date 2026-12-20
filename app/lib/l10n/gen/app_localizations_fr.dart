// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get widgetSettings => 'Paramètres du widget';

  @override
  String get currentLocation => 'Lieu actuel';

  @override
  String get addCity => 'Ajouter une ville';

  @override
  String get editLocations => 'Modifier les lieux';

  @override
  String get myLocations => 'Mes lieux';

  @override
  String get settings => 'Paramètres';

  @override
  String get noLocations => 'Aucun lieu sélectionné';

  @override
  String get on => 'Activé';

  @override
  String get off => 'Désactivé';

  @override
  String deleteLocation(Object name) {
    return 'Supprimer : $name';
  }

  @override
  String get searchHint => 'Entrez la ville ou le code postal';

  @override
  String get noConnection => 'Aucune connexion';

  @override
  String get close => 'Fermer';

  @override
  String get done => 'Terminé';

  @override
  String get retry => 'Réessayer';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Outils';

  @override
  String get lowAccuracy => 'Faible précision de localisation';

  @override
  String get locationServicesOff =>
      'Les services de localisation sont désactivés';

  @override
  String get locationRationale =>
      'L’application Météo a besoin d’accéder à la position de votre appareil pour vous fournir les prévisions locales';

  @override
  String get enableLocation => 'Activer la localisation';

  @override
  String get allow => 'Autoriser l\'accès';

  @override
  String get removeCurrentLocation => 'Supprimer le lieu actuel';

  @override
  String temperatureLabel(Object temp) {
    return 'Température actuelle : $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Température la plus haute du jour : $high, Température la plus basse du jour : $low';
  }

  @override
  String windChill(Object temp) {
    return 'Rafraîchissement $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, source : ';
  }

  @override
  String get poweredByOpenMeteo => 'Données météo : Open-Meteo';

  @override
  String get forecast => 'Prévisions';

  @override
  String get forecastHeading => 'Titre Prévisions';

  @override
  String get fiveDays => '5 j';

  @override
  String get tenDays => '10 j';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Élevée : $high. Basse : $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Élevée : $high. Basse : $low. Risque de précipitation : $pop pour cent';
  }

  @override
  String get details => 'Détails';

  @override
  String get feelsLike => 'Ressenti';

  @override
  String get humidity => 'Humidité';

  @override
  String get visibility => 'Visibilité';

  @override
  String get uvIndex => 'Indice UV';

  @override
  String get airQuality => 'Qualité de l\'air';

  @override
  String get uvLow => 'Faible';

  @override
  String get uvModerate => 'Modéré';

  @override
  String get uvHigh => 'Élevé';

  @override
  String get uvVeryHigh => 'Très élevé';

  @override
  String get uvExtreme => 'Extrême';

  @override
  String get aqiGood => 'Bonne';

  @override
  String get aqiFair => 'Assez bonne';

  @override
  String get aqiModerate => 'Moyenne';

  @override
  String get aqiPoor => 'Médiocre';

  @override
  String get aqiVeryPoor => 'Très médiocre';

  @override
  String get aqiExtremelyPoor => 'Extrêmement médiocre';

  @override
  String todayForecast(Object text) {
    return 'Aujourd’hui - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Ce soir - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'maximum $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Minimum $temp';
  }

  @override
  String get summaryWindLight => 'Vent faible et variable.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Vent de $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Vent $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Probabilité de précipitations $pop %.';
  }

  @override
  String get precipitation => 'Précipitations';

  @override
  String get morning => 'Matin';

  @override
  String get afternoon => 'Après-midi';

  @override
  String get evening => 'Soir';

  @override
  String get night => 'Nuit';

  @override
  String get precipNext2h => 'Précipitations dans les 2 prochaines heures :';

  @override
  String get windPressure => 'Vent et pression';

  @override
  String get wind => 'Vent';

  @override
  String get pressure => 'Baromètre';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Vent : $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Baromètre : $value $unit.';
  }

  @override
  String get sunMoon => 'Soleil et lune';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Lever du soleil : $rise. Coucher du soleil : $set';
  }

  @override
  String get moonPhase0 => 'Nouvelle lune';

  @override
  String get moonPhase1 => 'Quartier croissant';

  @override
  String get moonPhase2 => 'Premier quartier';

  @override
  String get moonPhase3 => 'Gibbeuse croissante';

  @override
  String get moonPhase4 => 'Pleine lune';

  @override
  String get moonPhase5 => 'Gibbeuse décroissante';

  @override
  String get moonPhase6 => 'Troisième quartier';

  @override
  String get moonPhase7 => 'Dernier quartier';

  @override
  String get map => 'Carte';

  @override
  String get mapHeading => 'Titre de la carte';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellite';

  @override
  String get openFullMap => 'Ouvrir la carte en plein écran';

  @override
  String get radarScale =>
      'Échelle de précipitations de 1 à 12 millimètres par heure';

  @override
  String alertsTitle(Object place) {
    return 'Alertes – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Source : $source';
  }

  @override
  String get loadError =>
      'Impossible d\'obtenir la météo.\nVérifiez votre connexion Internet.';

  @override
  String get openPhotoPage => 'Ouvrir la page de la photo';

  @override
  String get openOpenMeteo => 'Ouvrir le site d\'Open-Meteo';

  @override
  String get tempUnit => 'Unités';

  @override
  String get cellularLimits => 'Limite des données cellulaires';

  @override
  String get version => 'Version';

  @override
  String get dataWifiOnly => 'Wi-Fi uniquement - Aucune donnée cellulaire';

  @override
  String dataPerDay(Object mb) {
    return '$mb Mo par jour';
  }

  @override
  String get dataUnlimited => 'Données cellulaires illimitées';

  @override
  String get cellularLimitsInfo =>
      'Limite le téléchargement des photos de fond sur les données mobiles.';

  @override
  String get credits =>
      'Données météo : Open-Meteo.com (CC BY 4.0). Alertes : MeteoAlarm / NWS. Cartes : © OpenStreetMap, radar : RainViewer, nuages : EUMETSAT. Photos : Flickr, Openverse, Wikimedia Commons — droits réservés à leurs auteurs.';

  @override
  String get showPhoto => 'Afficher la photo';

  @override
  String get showBackground => 'Afficher le fond';

  @override
  String get showHighLow => 'Afficher les températures max/min';

  @override
  String get location => 'Lieu';

  @override
  String get openAppAddPlace => 'Ouvrez l\'application et ajoutez un lieu.';

  @override
  String get createWidget => 'Créer un widget';

  @override
  String get noWidgets => 'Ajouter le widget Météo sur votre écran d\'accueil';

  @override
  String get widgetClock => 'Pogoda avec horloge';

  @override
  String get widgetEmpty => 'Ouvrez l\'application Pogoda';

  @override
  String get condSunny => 'Ensoleillé';

  @override
  String get condClear => 'Dégagé';

  @override
  String get condMostlySunny => 'Très ensoleillé';

  @override
  String get condMostlyClear => 'Très dégagé';

  @override
  String get condPartlyCloudy => 'Partiellement couvert';

  @override
  String get condCloudy => 'Nuageux';

  @override
  String get condFog => 'Brouillard';

  @override
  String get condRime => 'Brouillard givrant';

  @override
  String get condLightDrizzle => 'Bruine légère';

  @override
  String get condDrizzle => 'Bruine';

  @override
  String get condDenseDrizzle => 'Bruine dense';

  @override
  String get condFreezingDrizzle => 'Bruine verglaçante';

  @override
  String get condLightRain => 'Pluie faible';

  @override
  String get condRain => 'Pluie';

  @override
  String get condHeavyRain => 'Fortes pluies';

  @override
  String get condFreezingRain => 'Pluie verglaçante';

  @override
  String get condLightSnow => 'Neige faible';

  @override
  String get condSnow => 'Neige';

  @override
  String get condHeavySnow => 'Importantes chutes de neige';

  @override
  String get condSnowGrains => 'Neige en grains';

  @override
  String get condLightShowers => 'Averses intermittentes';

  @override
  String get condShowers => 'Averses';

  @override
  String get condViolentShowers => 'Averses violentes';

  @override
  String get condLightSnowShowers => 'Averses de neige intermittentes';

  @override
  String get condSnowShowers => 'Averses de neige';

  @override
  String get condThunder => 'Orages violents';

  @override
  String get condThunderHail => 'Orage avec grêle';

  @override
  String get sumSunny => 'Ensoleillé';

  @override
  String get sumMostlySunny => 'Très ensoleillé';

  @override
  String get sumMostlyClear => 'Très dégagé';

  @override
  String get sumPartlyCloudy => 'Partiellement couvert';
}

/// The translations for French, as used in Canada (`fr_CA`).
class AppLocalizationsFrCa extends AppLocalizationsFr {
  AppLocalizationsFrCa() : super('fr_CA');

  @override
  String get searchHint => 'Entrez la ville/le code postal';

  @override
  String get lowAccuracy => 'Emplacement peu précis';

  @override
  String get locationRationale =>
      'L’application météo a besoin d’accéder à la position de votre appareil pour vous fournir les prévisions locales';

  @override
  String windChill(Object temp) {
    return 'Refroidissement éolien $temp';
  }

  @override
  String get fiveDays => '5 j';

  @override
  String get tenDays => '10 j';

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Élevée : $high. Basse : $low. Risque de précipitations : $pop pour cent';
  }

  @override
  String get feelsLike => 'Température ressentie';

  @override
  String get uvLow => 'Bas';

  @override
  String todayForecast(Object text) {
    return 'Aujourd\'hui - $text';
  }

  @override
  String get moonPhase1 => 'Premier croissant';

  @override
  String get moonPhase6 => 'Dernier quartier';

  @override
  String get moonPhase7 => 'Dernier croissant';

  @override
  String get dataWifiOnly => 'Wi-Fi uniquement - aucune donnée cellulaire';

  @override
  String get condClear => 'Effacer';

  @override
  String get condMostlySunny => 'Plutôt ensoleillé';

  @override
  String get condMostlyClear => 'Plutôt dégagé';

  @override
  String get condPartlyCloudy => 'Partiellement nuageux';

  @override
  String get condHeavyRain => 'Pluie abondante';

  @override
  String get condHeavySnow => 'Neige abondante';

  @override
  String get condLightShowers => 'Averses dispersées';

  @override
  String get condLightSnowShowers => 'Averses de neige dispersées';

  @override
  String get condThunder => 'Orages';

  @override
  String get sumMostlySunny => 'Plutôt ensoleillé';

  @override
  String get sumMostlyClear => 'Plutôt dégagé';

  @override
  String get sumPartlyCloudy => 'Partiellement nuageux';
}
