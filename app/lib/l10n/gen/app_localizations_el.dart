// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get widgetSettings => 'Ρυθμίσεις Widget';

  @override
  String get currentLocation => 'Τρέχουσα τοποθεσία';

  @override
  String get addCity => 'Προσθήκη πόλης';

  @override
  String get editLocations => 'Επεξεργασία τοποθεσιών';

  @override
  String get myLocations => 'Οι τοποθεσίες μου';

  @override
  String get settings => 'Ρυθμίσεις';

  @override
  String get noLocations => 'Δεν επιλέχθηκαν τοποθεσίες';

  @override
  String get on => 'Ενεργό';

  @override
  String get off => 'Ανενεργό';

  @override
  String deleteLocation(Object name) {
    return 'Διαγραφή: $name';
  }

  @override
  String get searchHint => 'Καταχωρήστε πόλη ή Τ.Κ.';

  @override
  String get noConnection => 'Δεν υπάρχει σύνδεση';

  @override
  String get close => 'Κλείσιμο';

  @override
  String get done => 'Τέλος';

  @override
  String get retry => 'Επανάληψη';

  @override
  String get menu => 'Μενού';

  @override
  String get tools => 'Εργαλεία';

  @override
  String get lowAccuracy => 'Ακρίβεια τοποθεσίας χαμηλή';

  @override
  String get locationServicesOff =>
      'Οι υπηρεσίες τοποθεσίας είναι απενεργοποιημένες';

  @override
  String get locationRationale =>
      'Ο Καιρός απαιτεί πρόσβαση στην τοποθεσία της συσκευής σας για εμφάνιση της τοπικής πρόγνωσης';

  @override
  String get enableLocation => 'Ενεργοποίηση τοποθεσίας';

  @override
  String get allow => 'Να επιτρέπεται η πρόσβαση';

  @override
  String get removeCurrentLocation => 'Αφαίρεση τρέχουσας τοποθεσίας';

  @override
  String temperatureLabel(Object temp) {
    return 'Τρέχουσα θερμοκρασία: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Υψηλότερη σημερινή θερμοκρασία: $high, Χαμηλότερη σημερινή θερμοκρασία: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Ψύχρα $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, πηγή: ';
  }

  @override
  String get poweredByOpenMeteo => 'Δεδομένα καιρού: Open-Meteo';

  @override
  String get forecast => 'Πρόγνωση';

  @override
  String get forecastHeading => 'Επικεφαλίδα πρόγνωσης';

  @override
  String get fiveDays => '5ημ';

  @override
  String get tenDays => '10ημ';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Υψηλή: $high. Χαμηλή: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Υψηλή: $high. Χαμηλή: $low. Πιθανότητα βροχόπτωσης: $pop τοις εκατό';
  }

  @override
  String get details => 'Λεπτομέρειες';

  @override
  String get feelsLike => 'Aίσθηση ως';

  @override
  String get humidity => 'Υγρασία';

  @override
  String get visibility => 'Ορατότητα';

  @override
  String get uvIndex => 'Δείκτης UV';

  @override
  String get airQuality => 'Ποιότητα αέρα';

  @override
  String get uvLow => 'Χαμηλ';

  @override
  String get uvModerate => 'Μέτρ';

  @override
  String get uvHigh => 'Υψηλ';

  @override
  String get uvVeryHigh => 'Πολύ υψηλ';

  @override
  String get uvExtreme => 'Ακρ';

  @override
  String get aqiGood => 'Καλή';

  @override
  String get aqiFair => 'Μέτρια καλή';

  @override
  String get aqiModerate => 'Μέτρια';

  @override
  String get aqiPoor => 'Κακή';

  @override
  String get aqiVeryPoor => 'Πολύ κακή';

  @override
  String get aqiExtremelyPoor => 'Εξαιρετικά κακή';

  @override
  String todayForecast(Object text) {
    return 'Σήμερα - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Απόψε - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'μέγιστη θερμοκρασία $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Ελάχιστη θερμοκρασία $temp';
  }

  @override
  String get summaryWindLight => 'Ασθενείς, μεταβλητοί άνεμοι.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Άνεμος από $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Άνεμος $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Πιθανότητα υετού $pop%.';
  }

  @override
  String get precipitation => 'Βροχή';

  @override
  String get morning => 'Πρωί';

  @override
  String get afternoon => 'Απόγευμα';

  @override
  String get evening => 'Βράδυ';

  @override
  String get night => 'Νύχτα';

  @override
  String get precipNext2h => 'Υετός τις επόμενες 2 ώρες:';

  @override
  String get windPressure => 'Άνεμος και πίεση';

  @override
  String get wind => 'Άνεμος';

  @override
  String get pressure => 'Βαρόμετρο';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Άνεμος: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Βαρόμετρο: $value $unit.';
  }

  @override
  String get sunMoon => 'Ήλιος και Σελήνη';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Ανατολή: $rise. Ανατολή: $set';
  }

  @override
  String get moonPhase0 => 'Νέα Σελήνη';

  @override
  String get moonPhase1 => 'Αύξων μηνίσκος';

  @override
  String get moonPhase2 => 'Πρώτο τέταρτο';

  @override
  String get moonPhase3 => 'Αύξουσα αμφίκυρτη';

  @override
  String get moonPhase4 => 'Πανσέληνος';

  @override
  String get moonPhase5 => 'Φθίνουσα αμφίκυρτη';

  @override
  String get moonPhase6 => 'Τελευταίο τέταρτο';

  @override
  String get moonPhase7 => 'Φθίνων μηνίσκος';

  @override
  String get map => 'Χάρτης';

  @override
  String get mapHeading => 'Επικεφαλίδα χάρτη';

  @override
  String get radar => 'Ραντάρ';

  @override
  String get satellite => 'Δορυφόρος';

  @override
  String get openFullMap => 'Άνοιγμα χάρτη σε πλήρη οθόνη';

  @override
  String get radarScale => 'Κλίμακα υετού από 1 έως 12 χιλιοστά την ώρα';

  @override
  String alertsTitle(Object place) {
    return 'Ειδοποιήσεις – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Πηγή: $source';
  }

  @override
  String get loadError =>
      'Δεν είναι δυνατή η λήψη του καιρού.\nΕλέγξτε τη σύνδεσή σας στο διαδίκτυο.';

  @override
  String get openPhotoPage => 'Άνοιγμα σελίδας φωτογραφίας';

  @override
  String get openOpenMeteo => 'Άνοιγμα ιστότοπου Open-Meteo';

  @override
  String get tempUnit => 'Μονάδες';

  @override
  String get cellularLimits => 'Όρια δεδομένων δικτύου κινητής τηλεφωνίας';

  @override
  String get version => 'Έκδοση';

  @override
  String get dataWifiOnly => 'Μόνο Wi-Fi - Χωρίς δεδομένα κινητής τηλεφωνίας';

  @override
  String dataPerDay(Object mb) {
    return '$mb MB ανά ημέρα';
  }

  @override
  String get dataUnlimited => 'Απεριόριστα δεδομένα κινητής τηλεφωνίας';

  @override
  String get cellularLimitsInfo =>
      'Περιορίζει τη λήψη φωτογραφιών φόντου μέσω δεδομένων κινητής.';

  @override
  String get credits =>
      'Δεδομένα καιρού: Open-Meteo.com (CC BY 4.0). Προειδοποιήσεις: MeteoAlarm / NWS. Χάρτες: © OpenStreetMap, ραντάρ: RainViewer, νέφη: EUMETSAT. Φωτογραφίες: Flickr, Openverse, Wikimedia Commons — τα δικαιώματα ανήκουν στους δημιουργούς.';

  @override
  String get showPhoto => 'Εμφάνιση φωτογραφίας';

  @override
  String get showBackground => 'Προβολή υπόβαθρου';

  @override
  String get showHighLow => 'Εμφάνιση ελάχ./μέγ. θερμοκρασίας';

  @override
  String get location => 'Τοποθεσία';

  @override
  String get openAppAddPlace =>
      'Ανοίξτε την εφαρμογή και προσθέστε μια τοποθεσία.';

  @override
  String get createWidget => 'Δημιουργία widget';

  @override
  String get noWidgets =>
      'Προσθέστε ένα γραφικό στοιχείο καιρού στην αρχική οθόνη';

  @override
  String get widgetClock => 'Pogoda με ρολόι';

  @override
  String get widgetEmpty => 'Ανοίξτε την εφαρμογή Pogoda';

  @override
  String get condSunny => 'Ηλιοφάνεια';

  @override
  String get condClear => 'Αίθριος';

  @override
  String get condMostlySunny => 'Κυρίως ηλιοφάνεια';

  @override
  String get condMostlyClear => 'Κυρίως αίθριος';

  @override
  String get condPartlyCloudy => 'Μερικές νεφώσεις';

  @override
  String get condCloudy => 'Νεφώσεις';

  @override
  String get condFog => 'Ομίχλη';

  @override
  String get condRime => 'Παγωμένη ομίχλη';

  @override
  String get condLightDrizzle => 'Ασθενές ψιχάλισμα';

  @override
  String get condDrizzle => 'Ψιλόβροχο';

  @override
  String get condDenseDrizzle => 'Πυκνό ψιχάλισμα';

  @override
  String get condFreezingDrizzle => 'Παγωμένο ψιλόβροχο';

  @override
  String get condLightRain => 'Ασθενής βροχή';

  @override
  String get condRain => 'Βροχόπτωση';

  @override
  String get condHeavyRain => 'Ισχυρές βροχοπτώσεις';

  @override
  String get condFreezingRain => 'Παγωμένη βροχή';

  @override
  String get condLightSnow => 'Ασθενής χιονόπτωση';

  @override
  String get condSnow => 'Χιονόπτωση';

  @override
  String get condHeavySnow => 'Ισχυρές χιονοπτώσεις';

  @override
  String get condSnowGrains => 'Χιονόκοκκοι';

  @override
  String get condLightShowers => 'Σποραδικές βροχοπτώσεις';

  @override
  String get condShowers => 'Σύντομες βροχοπτώσεις';

  @override
  String get condViolentShowers => 'Ισχυρές μπόρες';

  @override
  String get condLightSnowShowers => 'Σποραδικές χιονοπτώσεις';

  @override
  String get condSnowShowers => 'Σύντομες χιονοπτώσεις';

  @override
  String get condThunder => 'Καταιγίδες';

  @override
  String get condThunderHail => 'Καταιγίδα με χαλάζι';

  @override
  String get sumSunny => 'Ηλιοφάνεια';

  @override
  String get sumMostlySunny => 'Κυρίως ηλιοφάνεια';

  @override
  String get sumMostlyClear => 'Κυρίως αίθριος';

  @override
  String get sumPartlyCloudy => 'Μερικές νεφώσεις';
}
