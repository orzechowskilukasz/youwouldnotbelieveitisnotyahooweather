// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get widgetSettings => 'Widget Settings';

  @override
  String get currentLocation => 'Current Location';

  @override
  String get addCity => 'Add City';

  @override
  String get editLocations => 'Edit Locations';

  @override
  String get myLocations => 'My Locations';

  @override
  String get settings => 'Settings';

  @override
  String get noLocations => 'No Locations Selected';

  @override
  String get on => 'On';

  @override
  String get off => 'Off';

  @override
  String deleteLocation(Object name) {
    return 'Delete: $name';
  }

  @override
  String get searchHint => 'Enter the City or ZIP code';

  @override
  String get noConnection => 'No connection';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String get retry => 'Retry';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Tools';

  @override
  String get lowAccuracy => 'Low location accuracy';

  @override
  String get locationServicesOff => 'Location services are disabled';

  @override
  String get locationRationale =>
      'Weather needs to access your device location to provide your local forecast';

  @override
  String get enableLocation => 'Turn On Location';

  @override
  String get allow => 'Allow Access';

  @override
  String get removeCurrentLocation => 'Remove Current Location';

  @override
  String temperatureLabel(Object temp) {
    return 'Current Temperature: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Today\'s High: $high, Today\'s Low: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Windchill $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, source: ';
  }

  @override
  String get poweredByOpenMeteo => 'Weather data: Open-Meteo';

  @override
  String get forecast => 'Forecast';

  @override
  String get forecastHeading => 'Forecast Heading';

  @override
  String get fiveDays => '5d';

  @override
  String get tenDays => '10d';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. High: $high. Low: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. High: $high. Low: $low. Chance of precipitation: $pop percent';
  }

  @override
  String get details => 'Details';

  @override
  String get feelsLike => 'Feels like';

  @override
  String get humidity => 'Humidity';

  @override
  String get visibility => 'Visibility';

  @override
  String get uvIndex => 'UV Index';

  @override
  String get airQuality => 'Air Quality';

  @override
  String get uvLow => 'Low';

  @override
  String get uvModerate => 'Moderate';

  @override
  String get uvHigh => 'High';

  @override
  String get uvVeryHigh => 'Very High';

  @override
  String get uvExtreme => 'Extreme';

  @override
  String get aqiGood => 'Good';

  @override
  String get aqiFair => 'Fair';

  @override
  String get aqiModerate => 'Moderate';

  @override
  String get aqiPoor => 'Poor';

  @override
  String get aqiVeryPoor => 'Very poor';

  @override
  String get aqiExtremelyPoor => 'Extremely poor';

  @override
  String todayForecast(Object text) {
    return 'Today - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Tonight - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'high $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Low $temp';
  }

  @override
  String get summaryWindLight => 'Light, variable wind.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Wind from the $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Wind $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Chance of precipitation $pop%.';
  }

  @override
  String get precipitation => 'Precipitation';

  @override
  String get morning => 'Morning';

  @override
  String get afternoon => 'Afternoon';

  @override
  String get evening => 'Evening';

  @override
  String get night => 'Night';

  @override
  String get precipNext2h => 'Precipitation in the next 2 hours:';

  @override
  String get windPressure => 'Wind & Pressure';

  @override
  String get wind => 'Wind';

  @override
  String get pressure => 'Barometer';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Wind: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Barometer: $value $unit.';
  }

  @override
  String get sunMoon => 'Sun & Moon';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Sunrise: $rise. Sunset: $set';
  }

  @override
  String get moonPhase0 => 'New Moon';

  @override
  String get moonPhase1 => 'Waxing Crescent';

  @override
  String get moonPhase2 => 'First Quarter';

  @override
  String get moonPhase3 => 'Waxing Gibbous';

  @override
  String get moonPhase4 => 'Full Moon';

  @override
  String get moonPhase5 => 'Waning Gibbous';

  @override
  String get moonPhase6 => 'Third Quarter';

  @override
  String get moonPhase7 => 'Waning Crescent';

  @override
  String get map => 'Map';

  @override
  String get mapHeading => 'Map Heading';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satellite';

  @override
  String get openFullMap => 'Open the map in full screen';

  @override
  String get radarScale =>
      'Precipitation scale from 1 to 12 millimetres per hour';

  @override
  String alertsTitle(Object place) {
    return 'Alerts – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Source: $source';
  }

  @override
  String get loadError =>
      'Can\'t get the weather.\nCheck your internet connection.';

  @override
  String get openPhotoPage => 'Open the photo page';

  @override
  String get openOpenMeteo => 'Open the Open-Meteo website';

  @override
  String get tempUnit => 'Units';

  @override
  String get cellularLimits => 'Cellular Data Limits';

  @override
  String get version => 'Version';

  @override
  String get dataWifiOnly => 'Wi-Fi only - No cellular data';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB per day';
  }

  @override
  String get dataUnlimited => 'Unlimited cellular data';

  @override
  String get cellularLimitsInfo =>
      'Limits background photo downloads over mobile data.';

  @override
  String get credits =>
      'Weather data: Open-Meteo.com (CC BY 4.0). Alerts: MeteoAlarm / NWS. Maps: © OpenStreetMap, radar: RainViewer, clouds: EUMETSAT. Photos: Flickr, Openverse, Wikimedia Commons — rights belong to their authors.';

  @override
  String get showPhoto => 'Show photo';

  @override
  String get showBackground => 'Show background';

  @override
  String get showHighLow => 'Show Max/Min temperature';

  @override
  String get location => 'Location';

  @override
  String get openAppAddPlace => 'Open the app and add a place.';

  @override
  String get createWidget => 'Create Widget';

  @override
  String get noWidgets => 'Add a weather widget on your home screen';

  @override
  String get widgetClock => 'Pogoda with clock';

  @override
  String get widgetEmpty => 'Open the Pogoda app';

  @override
  String get condSunny => 'Sunny';

  @override
  String get condClear => 'Clear';

  @override
  String get condMostlySunny => 'Mostly Sunny';

  @override
  String get condMostlyClear => 'Mostly Clear';

  @override
  String get condPartlyCloudy => 'Partly Cloudy';

  @override
  String get condCloudy => 'Cloudy';

  @override
  String get condFog => 'Fog';

  @override
  String get condRime => 'Freezing fog';

  @override
  String get condLightDrizzle => 'Light drizzle';

  @override
  String get condDrizzle => 'Drizzle';

  @override
  String get condDenseDrizzle => 'Dense drizzle';

  @override
  String get condFreezingDrizzle => 'Freezing Drizzle';

  @override
  String get condLightRain => 'Light rain';

  @override
  String get condRain => 'Rain';

  @override
  String get condHeavyRain => 'Heavy Rain';

  @override
  String get condFreezingRain => 'Freezing Rain';

  @override
  String get condLightSnow => 'Light snow';

  @override
  String get condSnow => 'Snow';

  @override
  String get condHeavySnow => 'Heavy Snow';

  @override
  String get condSnowGrains => 'Snow grains';

  @override
  String get condLightShowers => 'Scattered Showers';

  @override
  String get condShowers => 'Showers';

  @override
  String get condViolentShowers => 'Violent showers';

  @override
  String get condLightSnowShowers => 'Scattered Snow Showers';

  @override
  String get condSnowShowers => 'Snow Showers';

  @override
  String get condThunder => 'Thunderstorms';

  @override
  String get condThunderHail => 'Thunderstorm with hail';

  @override
  String get sumSunny => 'Sunny';

  @override
  String get sumMostlySunny => 'Mostly Sunny';

  @override
  String get sumMostlyClear => 'Mostly Clear';

  @override
  String get sumPartlyCloudy => 'Partly Cloudy';
}

/// The translations for English, as used in Australia (`en_AU`).
class AppLocalizationsEnAu extends AppLocalizationsEn {
  AppLocalizationsEnAu() : super('en_AU');

  @override
  String get widgetSettings => 'Widget settings';

  @override
  String get currentLocation => 'Current location';

  @override
  String get addCity => 'Add city';

  @override
  String get editLocations => 'Edit locations';

  @override
  String get myLocations => 'My locations';

  @override
  String get noLocations => 'No locations selected';

  @override
  String get searchHint => 'Enter the city or postcode';

  @override
  String get enableLocation => 'Turn on location';

  @override
  String get allow => 'Allow access';

  @override
  String get removeCurrentLocation => 'Remove current location';

  @override
  String temperatureLabel(Object temp) {
    return 'Current temperature: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Today\'s high: $high, Today\'s low: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Wind chill $temp';
  }

  @override
  String get forecastHeading => 'Forecast heading';

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. High: $high. Low: $low. Chance of precipitation: $pop per cent';
  }

  @override
  String get uvIndex => 'UV index';

  @override
  String get airQuality => 'Air quality';

  @override
  String get uvVeryHigh => 'Very high';

  @override
  String todayForecast(Object text) {
    return 'Today – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Tonight – $text';
  }

  @override
  String get windPressure => 'Wind & pressure';

  @override
  String get sunMoon => 'Sun & moon';

  @override
  String get moonPhase0 => 'New moon';

  @override
  String get moonPhase1 => 'Waxing crescent';

  @override
  String get moonPhase2 => 'First quarter';

  @override
  String get moonPhase3 => 'Waxing gibbous';

  @override
  String get moonPhase4 => 'Full moon';

  @override
  String get moonPhase5 => 'Waning gibbous';

  @override
  String get moonPhase6 => 'Third quarter';

  @override
  String get moonPhase7 => 'Waning crescent';

  @override
  String get mapHeading => 'Map heading';

  @override
  String get cellularLimits => 'Mobile data limits';

  @override
  String get dataWifiOnly => 'Wi-Fi only – no mobile data';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB per day';
  }

  @override
  String get dataUnlimited => 'Unlimited mobile data';

  @override
  String get showHighLow => 'Show max/min temperature';

  @override
  String get createWidget => 'Create widget';

  @override
  String get noWidgets => 'Add a weather widget to your home screen';

  @override
  String get condMostlySunny => 'Mostly sunny';

  @override
  String get condMostlyClear => 'Mostly clear';

  @override
  String get condPartlyCloudy => 'Partly cloudy';

  @override
  String get condFreezingDrizzle => 'Freezing drizzle';

  @override
  String get condHeavyRain => 'Heavy rain';

  @override
  String get condFreezingRain => 'Freezing rain';

  @override
  String get condHeavySnow => 'Heavy snow';

  @override
  String get condLightShowers => 'Scattered showers';

  @override
  String get condLightSnowShowers => 'Scattered snow showers';

  @override
  String get condSnowShowers => 'Snow showers';

  @override
  String get sumMostlySunny => 'Mostly sunny';

  @override
  String get sumMostlyClear => 'Mostly clear';

  @override
  String get sumPartlyCloudy => 'Partly cloudy';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get widgetSettings => 'Widget settings';

  @override
  String get currentLocation => 'Current location';

  @override
  String get addCity => 'Add city';

  @override
  String get editLocations => 'Edit locations';

  @override
  String get myLocations => 'My locations';

  @override
  String get noLocations => 'No locations selected';

  @override
  String get searchHint => 'Enter the city or postcode';

  @override
  String get enableLocation => 'Turn on location';

  @override
  String get allow => 'Allow access';

  @override
  String get removeCurrentLocation => 'Remove current location';

  @override
  String temperatureLabel(Object temp) {
    return 'Current temperature: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Today\'s high: $high, Today\'s low: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Wind chill $temp';
  }

  @override
  String get forecastHeading => 'Forecast heading';

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. High: $high. Low: $low. Chance of precipitation: $pop per cent';
  }

  @override
  String get uvIndex => 'UV index';

  @override
  String get airQuality => 'Air quality';

  @override
  String get uvVeryHigh => 'Very high';

  @override
  String todayForecast(Object text) {
    return 'Today – $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Tonight – $text';
  }

  @override
  String get windPressure => 'Wind & pressure';

  @override
  String get sunMoon => 'Sun & moon';

  @override
  String get moonPhase0 => 'New moon';

  @override
  String get moonPhase1 => 'Waxing crescent';

  @override
  String get moonPhase2 => 'First quarter';

  @override
  String get moonPhase3 => 'Waxing gibbous';

  @override
  String get moonPhase4 => 'Full moon';

  @override
  String get moonPhase5 => 'Waning gibbous';

  @override
  String get moonPhase6 => 'Third quarter';

  @override
  String get moonPhase7 => 'Waning crescent';

  @override
  String get mapHeading => 'Map heading';

  @override
  String get cellularLimits => 'Mobile data limits';

  @override
  String get dataWifiOnly => 'Wi-Fi only – no mobile data';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB per day';
  }

  @override
  String get dataUnlimited => 'Unlimited mobile data';

  @override
  String get showHighLow => 'Show max/min temperature';

  @override
  String get createWidget => 'Create widget';

  @override
  String get noWidgets => 'Add a weather widget to your home screen';

  @override
  String get condMostlySunny => 'Mostly sunny';

  @override
  String get condMostlyClear => 'Mostly clear';

  @override
  String get condPartlyCloudy => 'Partly cloudy';

  @override
  String get condFreezingDrizzle => 'Freezing drizzle';

  @override
  String get condHeavyRain => 'Heavy rain';

  @override
  String get condFreezingRain => 'Freezing rain';

  @override
  String get condHeavySnow => 'Heavy snow';

  @override
  String get condLightShowers => 'Scattered showers';

  @override
  String get condLightSnowShowers => 'Scattered snow showers';

  @override
  String get condSnowShowers => 'Snow showers';

  @override
  String get sumMostlySunny => 'Mostly sunny';

  @override
  String get sumMostlyClear => 'Mostly clear';

  @override
  String get sumPartlyCloudy => 'Partly cloudy';
}
