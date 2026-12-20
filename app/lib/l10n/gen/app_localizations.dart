import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'AU'),
    Locale('en', 'GB'),
    Locale('es'),
    Locale('es', 'ES'),
    Locale('et'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('fr', 'CA'),
    Locale('gu'),
    Locale('he'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('kn'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('ml'),
    Locale('mr'),
    Locale('ms'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sr'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'HK'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @widgetSettings.
  ///
  /// In pl, this message translates to:
  /// **'Ustawienia widżetu'**
  String get widgetSettings;

  /// No description provided for @currentLocation.
  ///
  /// In pl, this message translates to:
  /// **'Bieżąca lokalizacja'**
  String get currentLocation;

  /// No description provided for @addCity.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj miasto'**
  String get addCity;

  /// No description provided for @editLocations.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj lokalizacje'**
  String get editLocations;

  /// No description provided for @myLocations.
  ///
  /// In pl, this message translates to:
  /// **'Moje lokalizacje'**
  String get myLocations;

  /// No description provided for @settings.
  ///
  /// In pl, this message translates to:
  /// **'Ustawienia'**
  String get settings;

  /// No description provided for @noLocations.
  ///
  /// In pl, this message translates to:
  /// **'Brak lokalizacji'**
  String get noLocations;

  /// No description provided for @on.
  ///
  /// In pl, this message translates to:
  /// **'Wł.'**
  String get on;

  /// No description provided for @off.
  ///
  /// In pl, this message translates to:
  /// **'Wył.'**
  String get off;

  /// No description provided for @deleteLocation.
  ///
  /// In pl, this message translates to:
  /// **'Usuń {name}'**
  String deleteLocation(Object name);

  /// No description provided for @searchHint.
  ///
  /// In pl, this message translates to:
  /// **'Podaj miasto/kod pocztowy'**
  String get searchHint;

  /// No description provided for @noConnection.
  ///
  /// In pl, this message translates to:
  /// **'Brak połączenia'**
  String get noConnection;

  /// No description provided for @close.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get close;

  /// No description provided for @done.
  ///
  /// In pl, this message translates to:
  /// **'Gotowe'**
  String get done;

  /// No description provided for @retry.
  ///
  /// In pl, this message translates to:
  /// **'Spróbuj ponownie'**
  String get retry;

  /// No description provided for @menu.
  ///
  /// In pl, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @tools.
  ///
  /// In pl, this message translates to:
  /// **'Narzędzia'**
  String get tools;

  /// No description provided for @lowAccuracy.
  ///
  /// In pl, this message translates to:
  /// **'Mała dokładność lokalizacji'**
  String get lowAccuracy;

  /// No description provided for @locationServicesOff.
  ///
  /// In pl, this message translates to:
  /// **'Serwery lokalizacji są wyłączone'**
  String get locationServicesOff;

  /// No description provided for @locationRationale.
  ///
  /// In pl, this message translates to:
  /// **'Aplikacja Pogoda wymaga dostępu do danych lokalizacji Twojego urządzenia w celu podania lokalnej prognozy'**
  String get locationRationale;

  /// No description provided for @enableLocation.
  ///
  /// In pl, this message translates to:
  /// **'Włącz lokalizację'**
  String get enableLocation;

  /// No description provided for @allow.
  ///
  /// In pl, this message translates to:
  /// **'Zezwól'**
  String get allow;

  /// No description provided for @removeCurrentLocation.
  ///
  /// In pl, this message translates to:
  /// **'Usuń bieżącą lokalizację'**
  String get removeCurrentLocation;

  /// No description provided for @temperatureLabel.
  ///
  /// In pl, this message translates to:
  /// **'Temperatura {temp}'**
  String temperatureLabel(Object temp);

  /// No description provided for @highLowLabel.
  ///
  /// In pl, this message translates to:
  /// **'Maksymalnie {high}, minimalnie {low}'**
  String highLowLabel(Object high, Object low);

  /// No description provided for @windChill.
  ///
  /// In pl, this message translates to:
  /// **'Chłodny wiatr {temp}'**
  String windChill(Object temp);

  /// No description provided for @photoCredit.
  ///
  /// In pl, this message translates to:
  /// **'© autor: {author}, źródło: '**
  String photoCredit(Object author);

  /// No description provided for @poweredByOpenMeteo.
  ///
  /// In pl, this message translates to:
  /// **'Obsługiwane przez Open-Meteo'**
  String get poweredByOpenMeteo;

  /// No description provided for @forecast.
  ///
  /// In pl, this message translates to:
  /// **'Prognoza'**
  String get forecast;

  /// No description provided for @forecastHeading.
  ///
  /// In pl, this message translates to:
  /// **'Nagłówek prognozy'**
  String get forecastHeading;

  /// No description provided for @fiveDays.
  ///
  /// In pl, this message translates to:
  /// **'5 dni'**
  String get fiveDays;

  /// No description provided for @tenDays.
  ///
  /// In pl, this message translates to:
  /// **'10 dni'**
  String get tenDays;

  /// No description provided for @dailyLabel.
  ///
  /// In pl, this message translates to:
  /// **'{day}, {condition}, maksymalnie {high}, minimalnie {low}'**
  String dailyLabel(Object day, Object condition, Object high, Object low);

  /// No description provided for @dailyLabelPop.
  ///
  /// In pl, this message translates to:
  /// **'{day}, {condition}, maksymalnie {high}, minimalnie {low}, opady {pop}%'**
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  );

  /// No description provided for @details.
  ///
  /// In pl, this message translates to:
  /// **'Szczegóły'**
  String get details;

  /// No description provided for @feelsLike.
  ///
  /// In pl, this message translates to:
  /// **'Odczuwalna'**
  String get feelsLike;

  /// No description provided for @humidity.
  ///
  /// In pl, this message translates to:
  /// **'Wilgotność'**
  String get humidity;

  /// No description provided for @visibility.
  ///
  /// In pl, this message translates to:
  /// **'Widoczność'**
  String get visibility;

  /// No description provided for @uvIndex.
  ///
  /// In pl, this message translates to:
  /// **'Indeks UV'**
  String get uvIndex;

  /// No description provided for @airQuality.
  ///
  /// In pl, this message translates to:
  /// **'Jakość powietrza'**
  String get airQuality;

  /// No description provided for @uvLow.
  ///
  /// In pl, this message translates to:
  /// **'Niski'**
  String get uvLow;

  /// No description provided for @uvModerate.
  ///
  /// In pl, this message translates to:
  /// **'Umiarkowany'**
  String get uvModerate;

  /// No description provided for @uvHigh.
  ///
  /// In pl, this message translates to:
  /// **'Wysoki'**
  String get uvHigh;

  /// No description provided for @uvVeryHigh.
  ///
  /// In pl, this message translates to:
  /// **'Bardzo wysoki'**
  String get uvVeryHigh;

  /// No description provided for @uvExtreme.
  ///
  /// In pl, this message translates to:
  /// **'Ekstremalny'**
  String get uvExtreme;

  /// No description provided for @aqiGood.
  ///
  /// In pl, this message translates to:
  /// **'Dobra'**
  String get aqiGood;

  /// No description provided for @aqiFair.
  ///
  /// In pl, this message translates to:
  /// **'Dość dobra'**
  String get aqiFair;

  /// No description provided for @aqiModerate.
  ///
  /// In pl, this message translates to:
  /// **'Umiarkowana'**
  String get aqiModerate;

  /// No description provided for @aqiPoor.
  ///
  /// In pl, this message translates to:
  /// **'Słaba'**
  String get aqiPoor;

  /// No description provided for @aqiVeryPoor.
  ///
  /// In pl, this message translates to:
  /// **'Bardzo słaba'**
  String get aqiVeryPoor;

  /// No description provided for @aqiExtremelyPoor.
  ///
  /// In pl, this message translates to:
  /// **'Skrajnie słaba'**
  String get aqiExtremelyPoor;

  /// No description provided for @todayForecast.
  ///
  /// In pl, this message translates to:
  /// **'Dziś w ciągu dnia - {text}'**
  String todayForecast(Object text);

  /// No description provided for @tonightForecast.
  ///
  /// In pl, this message translates to:
  /// **'Dziś w nocy - {text}'**
  String tonightForecast(Object text);

  /// No description provided for @summaryHigh.
  ///
  /// In pl, this message translates to:
  /// **'temperatura maksymalna {temp}'**
  String summaryHigh(Object temp);

  /// No description provided for @summaryLow.
  ///
  /// In pl, this message translates to:
  /// **'Temperatura minimalna {temp}'**
  String summaryLow(Object temp);

  /// No description provided for @summaryWindLight.
  ///
  /// In pl, this message translates to:
  /// **'Słaby, zmienny wiatr.'**
  String get summaryWindLight;

  /// No description provided for @summaryWindFrom.
  ///
  /// In pl, this message translates to:
  /// **'Wiatr z kierunku {dir}, {low}–{high} {unit}.'**
  String summaryWindFrom(Object dir, Object low, Object high, Object unit);

  /// No description provided for @summaryWind.
  ///
  /// In pl, this message translates to:
  /// **'Wiatr {low}–{high} {unit}.'**
  String summaryWind(Object low, Object high, Object unit);

  /// No description provided for @summaryPop.
  ///
  /// In pl, this message translates to:
  /// **'Prawdopodobieństwo opadów {pop}%.'**
  String summaryPop(Object pop);

  /// No description provided for @precipitation.
  ///
  /// In pl, this message translates to:
  /// **'Opad'**
  String get precipitation;

  /// No description provided for @morning.
  ///
  /// In pl, this message translates to:
  /// **'Rano'**
  String get morning;

  /// No description provided for @afternoon.
  ///
  /// In pl, this message translates to:
  /// **'Po południu'**
  String get afternoon;

  /// No description provided for @evening.
  ///
  /// In pl, this message translates to:
  /// **'Pod wieczór'**
  String get evening;

  /// No description provided for @night.
  ///
  /// In pl, this message translates to:
  /// **'Nocą'**
  String get night;

  /// No description provided for @precipNext2h.
  ///
  /// In pl, this message translates to:
  /// **'Opady w ciągu 2 godzin: '**
  String get precipNext2h;

  /// No description provided for @windPressure.
  ///
  /// In pl, this message translates to:
  /// **'Wiatr i ciśnienie'**
  String get windPressure;

  /// No description provided for @wind.
  ///
  /// In pl, this message translates to:
  /// **'Wiatr'**
  String get wind;

  /// No description provided for @pressure.
  ///
  /// In pl, this message translates to:
  /// **'Ciśnienie'**
  String get pressure;

  /// No description provided for @windLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wiatr {speed} {unit} {dir}.'**
  String windLabel(Object speed, Object unit, Object dir);

  /// No description provided for @pressureLabel.
  ///
  /// In pl, this message translates to:
  /// **'Ciśnienie {value} {unit}'**
  String pressureLabel(Object value, Object unit);

  /// No description provided for @sunMoon.
  ///
  /// In pl, this message translates to:
  /// **'Słońce i Księżyc'**
  String get sunMoon;

  /// No description provided for @sunLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wschód słońca {rise}, zachód {set}'**
  String sunLabel(Object rise, Object set);

  /// No description provided for @moonPhase0.
  ///
  /// In pl, this message translates to:
  /// **'Nów'**
  String get moonPhase0;

  /// No description provided for @moonPhase1.
  ///
  /// In pl, this message translates to:
  /// **'Przybywający sierp'**
  String get moonPhase1;

  /// No description provided for @moonPhase2.
  ///
  /// In pl, this message translates to:
  /// **'Pierwsza kwadra'**
  String get moonPhase2;

  /// No description provided for @moonPhase3.
  ///
  /// In pl, this message translates to:
  /// **'Przybywający garb'**
  String get moonPhase3;

  /// No description provided for @moonPhase4.
  ///
  /// In pl, this message translates to:
  /// **'Pełnia'**
  String get moonPhase4;

  /// No description provided for @moonPhase5.
  ///
  /// In pl, this message translates to:
  /// **'Ubywający garb'**
  String get moonPhase5;

  /// No description provided for @moonPhase6.
  ///
  /// In pl, this message translates to:
  /// **'Ostatnia kwadra'**
  String get moonPhase6;

  /// No description provided for @moonPhase7.
  ///
  /// In pl, this message translates to:
  /// **'Ubywający sierp'**
  String get moonPhase7;

  /// No description provided for @map.
  ///
  /// In pl, this message translates to:
  /// **'Mapa'**
  String get map;

  /// No description provided for @mapHeading.
  ///
  /// In pl, this message translates to:
  /// **'Nagłówek mapy'**
  String get mapHeading;

  /// No description provided for @radar.
  ///
  /// In pl, this message translates to:
  /// **'Radar'**
  String get radar;

  /// No description provided for @satellite.
  ///
  /// In pl, this message translates to:
  /// **'Satelita'**
  String get satellite;

  /// No description provided for @openFullMap.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz mapę na pełnym ekranie'**
  String get openFullMap;

  /// No description provided for @radarScale.
  ///
  /// In pl, this message translates to:
  /// **'Skala opadów od 1 do 12 milimetrów na godzinę'**
  String get radarScale;

  /// No description provided for @alertsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Ostrzeżenia – {place}'**
  String alertsTitle(Object place);

  /// No description provided for @alertSource.
  ///
  /// In pl, this message translates to:
  /// **'Źródło: {source}'**
  String alertSource(Object source);

  /// No description provided for @loadError.
  ///
  /// In pl, this message translates to:
  /// **'Nie można pobrać pogody.\nSprawdź połączenie z internetem.'**
  String get loadError;

  /// No description provided for @openPhotoPage.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz stronę zdjęcia'**
  String get openPhotoPage;

  /// No description provided for @openOpenMeteo.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz stronę Open-Meteo'**
  String get openOpenMeteo;

  /// No description provided for @tempUnit.
  ///
  /// In pl, this message translates to:
  /// **'Jednostka temp.'**
  String get tempUnit;

  /// No description provided for @cellularLimits.
  ///
  /// In pl, this message translates to:
  /// **'Limity dla sieci komórkowych'**
  String get cellularLimits;

  /// No description provided for @version.
  ///
  /// In pl, this message translates to:
  /// **'Wersja'**
  String get version;

  /// No description provided for @dataWifiOnly.
  ///
  /// In pl, this message translates to:
  /// **'Tylko Wifi — bez łączności komórkowej'**
  String get dataWifiOnly;

  /// No description provided for @dataPerDay.
  ///
  /// In pl, this message translates to:
  /// **'{mb} MB na dzień'**
  String dataPerDay(Object mb);

  /// No description provided for @dataUnlimited.
  ///
  /// In pl, this message translates to:
  /// **'Nielimitowany pakiet danych komórkowych'**
  String get dataUnlimited;

  /// No description provided for @cellularLimitsInfo.
  ///
  /// In pl, this message translates to:
  /// **'Ogranicza pobieranie zdjęć tła przez sieć komórkową.'**
  String get cellularLimitsInfo;

  /// No description provided for @credits.
  ///
  /// In pl, this message translates to:
  /// **'Dane pogodowe: Open-Meteo.com (CC BY 4.0). Ostrzeżenia: MeteoAlarm / NWS. Mapy: © OpenStreetMap, radar: RainViewer, chmury: EUMETSAT. Zdjęcia: Flickr, Openverse, Wikimedia Commons — prawa należą do autorów.'**
  String get credits;

  /// No description provided for @showPhoto.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż zdjęcie'**
  String get showPhoto;

  /// No description provided for @showBackground.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż tło'**
  String get showBackground;

  /// No description provided for @showHighLow.
  ///
  /// In pl, this message translates to:
  /// **'Pokaż temperaturę min./maks.'**
  String get showHighLow;

  /// No description provided for @location.
  ///
  /// In pl, this message translates to:
  /// **'Lokalizacja'**
  String get location;

  /// No description provided for @openAppAddPlace.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz aplikację i dodaj miejsce.'**
  String get openAppAddPlace;

  /// No description provided for @createWidget.
  ///
  /// In pl, this message translates to:
  /// **'Utwórz widżet'**
  String get createWidget;

  /// No description provided for @noWidgets.
  ///
  /// In pl, this message translates to:
  /// **'Brak widżetów na ekranie głównym. Przytrzymaj puste miejsce na ekranie głównym, wybierz „Widżety” i dodaj widżet Pogoda.'**
  String get noWidgets;

  /// No description provided for @widgetClock.
  ///
  /// In pl, this message translates to:
  /// **'Pogoda z zegarem'**
  String get widgetClock;

  /// No description provided for @widgetEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz aplikację Pogoda'**
  String get widgetEmpty;

  /// No description provided for @condSunny.
  ///
  /// In pl, this message translates to:
  /// **'Słonecznie'**
  String get condSunny;

  /// No description provided for @condClear.
  ///
  /// In pl, this message translates to:
  /// **'Bezchmurnie'**
  String get condClear;

  /// No description provided for @condMostlySunny.
  ///
  /// In pl, this message translates to:
  /// **'Przeważnie słonecznie'**
  String get condMostlySunny;

  /// No description provided for @condMostlyClear.
  ///
  /// In pl, this message translates to:
  /// **'Przeważnie bezchmurnie'**
  String get condMostlyClear;

  /// No description provided for @condPartlyCloudy.
  ///
  /// In pl, this message translates to:
  /// **'Częściowe zachmurzenie'**
  String get condPartlyCloudy;

  /// No description provided for @condCloudy.
  ///
  /// In pl, this message translates to:
  /// **'Pochmurno'**
  String get condCloudy;

  /// No description provided for @condFog.
  ///
  /// In pl, this message translates to:
  /// **'Mgła'**
  String get condFog;

  /// No description provided for @condRime.
  ///
  /// In pl, this message translates to:
  /// **'Szadź'**
  String get condRime;

  /// No description provided for @condLightDrizzle.
  ///
  /// In pl, this message translates to:
  /// **'Lekka mżawka'**
  String get condLightDrizzle;

  /// No description provided for @condDrizzle.
  ///
  /// In pl, this message translates to:
  /// **'Mżawka'**
  String get condDrizzle;

  /// No description provided for @condDenseDrizzle.
  ///
  /// In pl, this message translates to:
  /// **'Gęsta mżawka'**
  String get condDenseDrizzle;

  /// No description provided for @condFreezingDrizzle.
  ///
  /// In pl, this message translates to:
  /// **'Marznąca mżawka'**
  String get condFreezingDrizzle;

  /// No description provided for @condLightRain.
  ///
  /// In pl, this message translates to:
  /// **'Lekki deszcz'**
  String get condLightRain;

  /// No description provided for @condRain.
  ///
  /// In pl, this message translates to:
  /// **'Deszcz'**
  String get condRain;

  /// No description provided for @condHeavyRain.
  ///
  /// In pl, this message translates to:
  /// **'Ulewny deszcz'**
  String get condHeavyRain;

  /// No description provided for @condFreezingRain.
  ///
  /// In pl, this message translates to:
  /// **'Marznący deszcz'**
  String get condFreezingRain;

  /// No description provided for @condLightSnow.
  ///
  /// In pl, this message translates to:
  /// **'Lekki śnieg'**
  String get condLightSnow;

  /// No description provided for @condSnow.
  ///
  /// In pl, this message translates to:
  /// **'Śnieg'**
  String get condSnow;

  /// No description provided for @condHeavySnow.
  ///
  /// In pl, this message translates to:
  /// **'Intensywne opady śniegu'**
  String get condHeavySnow;

  /// No description provided for @condSnowGrains.
  ///
  /// In pl, this message translates to:
  /// **'Ziarnisty śnieg'**
  String get condSnowGrains;

  /// No description provided for @condLightShowers.
  ///
  /// In pl, this message translates to:
  /// **'Przelotne opady deszczu'**
  String get condLightShowers;

  /// No description provided for @condShowers.
  ///
  /// In pl, this message translates to:
  /// **'Przelotne opady'**
  String get condShowers;

  /// No description provided for @condViolentShowers.
  ///
  /// In pl, this message translates to:
  /// **'Gwałtowne ulewy'**
  String get condViolentShowers;

  /// No description provided for @condLightSnowShowers.
  ///
  /// In pl, this message translates to:
  /// **'Przelotny deszcz ze śniegiem'**
  String get condLightSnowShowers;

  /// No description provided for @condSnowShowers.
  ///
  /// In pl, this message translates to:
  /// **'Przelotne opady śniegu'**
  String get condSnowShowers;

  /// No description provided for @condThunder.
  ///
  /// In pl, this message translates to:
  /// **'Burza'**
  String get condThunder;

  /// No description provided for @condThunderHail.
  ///
  /// In pl, this message translates to:
  /// **'Burza z gradem'**
  String get condThunderHail;

  /// No description provided for @sumSunny.
  ///
  /// In pl, this message translates to:
  /// **'Przewaga słońca'**
  String get sumSunny;

  /// No description provided for @sumMostlySunny.
  ///
  /// In pl, this message translates to:
  /// **'Przeważnie słonecznie'**
  String get sumMostlySunny;

  /// No description provided for @sumMostlyClear.
  ///
  /// In pl, this message translates to:
  /// **'Przeważnie bez zachmurzenia'**
  String get sumMostlyClear;

  /// No description provided for @sumPartlyCloudy.
  ///
  /// In pl, this message translates to:
  /// **'Zmienne zachmurzenie'**
  String get sumPartlyCloudy;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bg',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'fi',
    'fil',
    'fr',
    'gu',
    'he',
    'hi',
    'hr',
    'hu',
    'id',
    'it',
    'ja',
    'kn',
    'ko',
    'lt',
    'lv',
    'ml',
    'mr',
    'ms',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sr',
    'sv',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'AU':
            return AppLocalizationsEnAu();
          case 'GB':
            return AppLocalizationsEnGb();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case 'ES':
            return AppLocalizationsEsEs();
        }
        break;
      }
    case 'fr':
      {
        switch (locale.countryCode) {
          case 'CA':
            return AppLocalizationsFrCa();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'HK':
            return AppLocalizationsZhHk();
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'gu':
      return AppLocalizationsGu();
    case 'he':
      return AppLocalizationsHe();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'ml':
      return AppLocalizationsMl();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
