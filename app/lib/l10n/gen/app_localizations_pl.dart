// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get widgetSettings => 'Ustawienia widżetu';

  @override
  String get currentLocation => 'Bieżąca lokalizacja';

  @override
  String get addCity => 'Dodaj miasto';

  @override
  String get editLocations => 'Edytuj lokalizacje';

  @override
  String get myLocations => 'Moje lokalizacje';

  @override
  String get settings => 'Ustawienia';

  @override
  String get noLocations => 'Brak lokalizacji';

  @override
  String get on => 'Wł.';

  @override
  String get off => 'Wył.';

  @override
  String deleteLocation(Object name) {
    return 'Usuń $name';
  }

  @override
  String get searchHint => 'Podaj miasto/kod pocztowy';

  @override
  String get noConnection => 'Brak połączenia';

  @override
  String get close => 'Zamknij';

  @override
  String get done => 'Gotowe';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Narzędzia';

  @override
  String get lowAccuracy => 'Mała dokładność lokalizacji';

  @override
  String get locationServicesOff => 'Serwery lokalizacji są wyłączone';

  @override
  String get locationRationale =>
      'Aplikacja Pogoda wymaga dostępu do danych lokalizacji Twojego urządzenia w celu podania lokalnej prognozy';

  @override
  String get enableLocation => 'Włącz lokalizację';

  @override
  String get allow => 'Zezwól';

  @override
  String get removeCurrentLocation => 'Usuń bieżącą lokalizację';

  @override
  String temperatureLabel(Object temp) {
    return 'Temperatura $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Maksymalnie $high, minimalnie $low';
  }

  @override
  String windChill(Object temp) {
    return 'Chłodny wiatr $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© autor: $author, źródło: ';
  }

  @override
  String get poweredByOpenMeteo => 'Obsługiwane przez Open-Meteo';

  @override
  String get forecast => 'Prognoza';

  @override
  String get forecastHeading => 'Nagłówek prognozy';

  @override
  String get fiveDays => '5 dni';

  @override
  String get tenDays => '10 dni';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day, $condition, maksymalnie $high, minimalnie $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day, $condition, maksymalnie $high, minimalnie $low, opady $pop%';
  }

  @override
  String get details => 'Szczegóły';

  @override
  String get feelsLike => 'Odczuwalna';

  @override
  String get humidity => 'Wilgotność';

  @override
  String get visibility => 'Widoczność';

  @override
  String get uvIndex => 'Indeks UV';

  @override
  String get airQuality => 'Jakość powietrza';

  @override
  String get uvLow => 'Niski';

  @override
  String get uvModerate => 'Umiarkowany';

  @override
  String get uvHigh => 'Wysoki';

  @override
  String get uvVeryHigh => 'Bardzo wysoki';

  @override
  String get uvExtreme => 'Ekstremalny';

  @override
  String get aqiGood => 'Dobra';

  @override
  String get aqiFair => 'Dość dobra';

  @override
  String get aqiModerate => 'Umiarkowana';

  @override
  String get aqiPoor => 'Słaba';

  @override
  String get aqiVeryPoor => 'Bardzo słaba';

  @override
  String get aqiExtremelyPoor => 'Skrajnie słaba';

  @override
  String todayForecast(Object text) {
    return 'Dziś w ciągu dnia - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Dziś w nocy - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'temperatura maksymalna $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Temperatura minimalna $temp';
  }

  @override
  String get summaryWindLight => 'Słaby, zmienny wiatr.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Wiatr z kierunku $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Wiatr $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Prawdopodobieństwo opadów $pop%.';
  }

  @override
  String get precipitation => 'Opad';

  @override
  String get morning => 'Rano';

  @override
  String get afternoon => 'Po południu';

  @override
  String get evening => 'Pod wieczór';

  @override
  String get night => 'Nocą';

  @override
  String get precipNext2h => 'Opady w ciągu 2 godzin: ';

  @override
  String get windPressure => 'Wiatr i ciśnienie';

  @override
  String get wind => 'Wiatr';

  @override
  String get pressure => 'Ciśnienie';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Wiatr $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Ciśnienie $value $unit';
  }

  @override
  String get sunMoon => 'Słońce i Księżyc';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Wschód słońca $rise, zachód $set';
  }

  @override
  String get moonPhase0 => 'Nów';

  @override
  String get moonPhase1 => 'Przybywający sierp';

  @override
  String get moonPhase2 => 'Pierwsza kwadra';

  @override
  String get moonPhase3 => 'Przybywający garb';

  @override
  String get moonPhase4 => 'Pełnia';

  @override
  String get moonPhase5 => 'Ubywający garb';

  @override
  String get moonPhase6 => 'Ostatnia kwadra';

  @override
  String get moonPhase7 => 'Ubywający sierp';

  @override
  String get map => 'Mapa';

  @override
  String get mapHeading => 'Nagłówek mapy';

  @override
  String get radar => 'Radar';

  @override
  String get satellite => 'Satelita';

  @override
  String get openFullMap => 'Otwórz mapę na pełnym ekranie';

  @override
  String get radarScale => 'Skala opadów od 1 do 12 milimetrów na godzinę';

  @override
  String alertsTitle(Object place) {
    return 'Ostrzeżenia – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Źródło: $source';
  }

  @override
  String get loadError =>
      'Nie można pobrać pogody.\nSprawdź połączenie z internetem.';

  @override
  String get openPhotoPage => 'Otwórz stronę zdjęcia';

  @override
  String get openOpenMeteo => 'Otwórz stronę Open-Meteo';

  @override
  String get tempUnit => 'Jednostka temp.';

  @override
  String get cellularLimits => 'Limity dla sieci komórkowych';

  @override
  String get version => 'Wersja';

  @override
  String get dataWifiOnly => 'Tylko Wifi — bez łączności komórkowej';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB na dzień';
  }

  @override
  String get dataUnlimited => 'Nielimitowany pakiet danych komórkowych';

  @override
  String get cellularLimitsInfo =>
      'Ogranicza pobieranie zdjęć tła przez sieć komórkową.';

  @override
  String get credits =>
      'Dane pogodowe: Open-Meteo.com (CC BY 4.0). Ostrzeżenia: MeteoAlarm / NWS. Mapy: © OpenStreetMap, radar: RainViewer, chmury: EUMETSAT. Zdjęcia: Flickr, Openverse, Wikimedia Commons — prawa należą do autorów.';

  @override
  String get showPhoto => 'Pokaż zdjęcie';

  @override
  String get showBackground => 'Pokaż tło';

  @override
  String get showHighLow => 'Pokaż temperaturę min./maks.';

  @override
  String get location => 'Lokalizacja';

  @override
  String get openAppAddPlace => 'Otwórz aplikację i dodaj miejsce.';

  @override
  String get createWidget => 'Utwórz widżet';

  @override
  String get noWidgets =>
      'Brak widżetów na ekranie głównym. Przytrzymaj puste miejsce na ekranie głównym, wybierz „Widżety” i dodaj widżet Pogoda.';

  @override
  String get widgetClock => 'Pogoda z zegarem';

  @override
  String get widgetEmpty => 'Otwórz aplikację Pogoda';

  @override
  String get condSunny => 'Słonecznie';

  @override
  String get condClear => 'Bezchmurnie';

  @override
  String get condMostlySunny => 'Przeważnie słonecznie';

  @override
  String get condMostlyClear => 'Przeważnie bezchmurnie';

  @override
  String get condPartlyCloudy => 'Częściowe zachmurzenie';

  @override
  String get condCloudy => 'Pochmurno';

  @override
  String get condFog => 'Mgła';

  @override
  String get condRime => 'Szadź';

  @override
  String get condLightDrizzle => 'Lekka mżawka';

  @override
  String get condDrizzle => 'Mżawka';

  @override
  String get condDenseDrizzle => 'Gęsta mżawka';

  @override
  String get condFreezingDrizzle => 'Marznąca mżawka';

  @override
  String get condLightRain => 'Lekki deszcz';

  @override
  String get condRain => 'Deszcz';

  @override
  String get condHeavyRain => 'Ulewny deszcz';

  @override
  String get condFreezingRain => 'Marznący deszcz';

  @override
  String get condLightSnow => 'Lekki śnieg';

  @override
  String get condSnow => 'Śnieg';

  @override
  String get condHeavySnow => 'Intensywne opady śniegu';

  @override
  String get condSnowGrains => 'Ziarnisty śnieg';

  @override
  String get condLightShowers => 'Przelotne opady deszczu';

  @override
  String get condShowers => 'Przelotne opady';

  @override
  String get condViolentShowers => 'Gwałtowne ulewy';

  @override
  String get condLightSnowShowers => 'Przelotny deszcz ze śniegiem';

  @override
  String get condSnowShowers => 'Przelotne opady śniegu';

  @override
  String get condThunder => 'Burza';

  @override
  String get condThunderHail => 'Burza z gradem';

  @override
  String get sumSunny => 'Przewaga słońca';

  @override
  String get sumMostlySunny => 'Przeważnie słonecznie';

  @override
  String get sumMostlyClear => 'Przeważnie bez zachmurzenia';

  @override
  String get sumPartlyCloudy => 'Zmienne zachmurzenie';
}
