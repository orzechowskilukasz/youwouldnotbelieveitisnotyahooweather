// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get widgetSettings => 'విడ్జెట్ సెట్టింగ్‌లు';

  @override
  String get currentLocation => 'ప్రస్తుత ప్రదేశం';

  @override
  String get addCity => 'నగరాన్ని చేర్చు';

  @override
  String get editLocations => 'ప్రదేశాలను సవరించు';

  @override
  String get myLocations => 'నా ప్రదేశాలు';

  @override
  String get settings => 'సెట్టింగ్‌లు';

  @override
  String get noLocations => 'ప్రదేశాలు ఏవి కనుగొనబడలేవు';

  @override
  String get on => 'ఆన్‌లో ఉంది';

  @override
  String get off => 'ఆఫ్‌లో ఉంది';

  @override
  String deleteLocation(Object name) {
    return 'తొలగించు: $name';
  }

  @override
  String get searchHint => 'నగరం లేదా జిప్‌ను నమోదు చేయండి';

  @override
  String get noConnection => 'కనెక్షన్ లేదు';

  @override
  String get close => 'మూసివేయి';

  @override
  String get done => 'పూర్తయింది';

  @override
  String get retry => 'మళ్లీ ప్రయత్నించండి';

  @override
  String get menu => 'మెనూ';

  @override
  String get tools => 'సాధనాలు';

  @override
  String get lowAccuracy => 'తక్కువ స్థాన ఖచ్చితక్వం';

  @override
  String get locationServicesOff => 'ప్రదేశ సేవలు డిసేబుల్ చేయబడ్డాయి';

  @override
  String get locationRationale =>
      'మీ స్థానిక వాతావరణ సూచనను అందించడానికి వాతావరణం మీ పరికర ప్రదేశాన్ని ప్రాప్యత చేయాలి';

  @override
  String get enableLocation => 'ప్రదేశాన్ని ఆన్ చేయండి';

  @override
  String get allow => 'ప్రాప్యతను అనుమతించండి';

  @override
  String get removeCurrentLocation => 'ప్రదేశం ప్రదేశాన్ని తీసివేయి';

  @override
  String temperatureLabel(Object temp) {
    return 'ప్రస్తుత ఉష్ణోగ్రత: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'ఈరోజు అత్యధిక ఉష్ణోగ్రత: $high, ఈరోజు తక్కువ ఉష్ణోగ్రత: $low';
  }

  @override
  String windChill(Object temp) {
    return 'చల్లని గాలి $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, మూలం: ';
  }

  @override
  String get poweredByOpenMeteo => 'వాతావరణ డేటా: Open-Meteo';

  @override
  String get forecast => 'వాతావరణ సూచన';

  @override
  String get forecastHeading => 'వాతావరణ సూచన శీర్షిక';

  @override
  String get fiveDays => '5రో';

  @override
  String get tenDays => '10రో';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. అత్యధిక: $high. తక్కువ: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. అత్యధిక: $high. తక్కువ: $low. వర్షపాతం అయ్యే అవకాశం: $pop శాతం';
  }

  @override
  String get details => 'వివరాలు';

  @override
  String get feelsLike => 'ఇలా ఉండవచ్చు';

  @override
  String get humidity => 'ఆర్ద్రత';

  @override
  String get visibility => 'దృగ్గోచరత';

  @override
  String get uvIndex => 'UV సూచిక';

  @override
  String get airQuality => 'గాలి నాణ్యత';

  @override
  String get uvLow => 'తక్కువ';

  @override
  String get uvModerate => 'మధ్యస్థ';

  @override
  String get uvHigh => 'అధిక';

  @override
  String get uvVeryHigh => 'చాలా అధికం';

  @override
  String get uvExtreme => 'అత్యంత';

  @override
  String get aqiGood => 'మంచిది';

  @override
  String get aqiFair => 'ఫర్వాలేదు';

  @override
  String get aqiModerate => 'మధ్యస్థం';

  @override
  String get aqiPoor => 'బాగాలేదు';

  @override
  String get aqiVeryPoor => 'చాలా బాగాలేదు';

  @override
  String get aqiExtremelyPoor => 'అత్యంత దారుణం';

  @override
  String todayForecast(Object text) {
    return 'ఈరోజు - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'ఈరాత్రి - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'గరిష్ఠం $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'కనిష్ఠం $temp';
  }

  @override
  String get summaryWindLight => 'తేలికపాటి, మారుతున్న గాలి.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir దిశ నుండి గాలి, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'గాలి $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'వర్షపాతం సంభావ్యత $pop%.';
  }

  @override
  String get precipitation => 'వర్షపాతం';

  @override
  String get morning => 'ఉదయం';

  @override
  String get afternoon => 'మధ్యాహ్నం';

  @override
  String get evening => 'సాయంత్రం';

  @override
  String get night => 'రాత్రి';

  @override
  String get precipNext2h => 'రాబోయే 2 గంటల్లో వర్షపాతం:';

  @override
  String get windPressure => 'గాలి మరియు ఒత్తిడి';

  @override
  String get wind => 'గాలి';

  @override
  String get pressure => 'బారోమీటర్';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'గాలి: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'బారోమీటర్: $value $unit.';
  }

  @override
  String get sunMoon => 'సూర్యుడు మరియు చంద్రుడు';

  @override
  String sunLabel(Object rise, Object set) {
    return 'సూర్యోదయం: $rise. సూర్యాస్తమయం: $set';
  }

  @override
  String get moonPhase0 => 'అమావాస్య';

  @override
  String get moonPhase1 => 'వృద్ధి చెందుతున్న నెలవంక';

  @override
  String get moonPhase2 => 'ప్రథమ పాదం';

  @override
  String get moonPhase3 => 'వృద్ధి చెందుతున్న చంద్రుడు';

  @override
  String get moonPhase4 => 'పౌర్ణమి';

  @override
  String get moonPhase5 => 'క్షీణిస్తున్న చంద్రుడు';

  @override
  String get moonPhase6 => 'చివరి పాదం';

  @override
  String get moonPhase7 => 'క్షీణిస్తున్న నెలవంక';

  @override
  String get map => 'మ్యాప్';

  @override
  String get mapHeading => 'మ్యాప్ శీర్షిక';

  @override
  String get radar => 'రాడార్';

  @override
  String get satellite => 'శాటిలైట్';

  @override
  String get openFullMap => 'మ్యాప్‌ను పూర్తి స్క్రీన్‌లో తెరవండి';

  @override
  String get radarScale => 'గంటకు 1 నుండి 12 మిల్లీమీటర్ల వర్షపాత స్కేల్';

  @override
  String alertsTitle(Object place) {
    return 'హెచ్చరికలు – $place';
  }

  @override
  String alertSource(Object source) {
    return 'మూలం: $source';
  }

  @override
  String get loadError =>
      'వాతావరణాన్ని పొందడం సాధ్యం కాలేదు.\nమీ ఇంటర్నెట్ కనెక్షన్‌ను తనిఖీ చేయండి.';

  @override
  String get openPhotoPage => 'ఫోటో పేజీని తెరవండి';

  @override
  String get openOpenMeteo => 'Open-Meteo వెబ్‌సైట్‌ను తెరవండి';

  @override
  String get tempUnit => 'యూనిట్‌లు';

  @override
  String get cellularLimits => 'సెల్యూలార్ డేటా పరిమితులు';

  @override
  String get version => 'వెర్షన్';

  @override
  String get dataWifiOnly => 'Wi-Fi మాత్రమే - సెల్యూలార్ డేటా';

  @override
  String dataPerDay(Object mb) {
    return 'ప్రతిరోజు $mb';
  }

  @override
  String get dataUnlimited => 'అపరమిత సెల్యూలార్ డేటా';

  @override
  String get cellularLimitsInfo =>
      'మొబైల్ డేటాలో నేపథ్య ఫోటోల డౌన్‌లోడ్‌లను పరిమితం చేస్తుంది.';

  @override
  String get credits =>
      'వాతావరణ డేటా: Open-Meteo.com (CC BY 4.0). హెచ్చరికలు: MeteoAlarm / NWS. మ్యాప్‌లు: © OpenStreetMap, రాడార్: RainViewer, మేఘాలు: EUMETSAT. ఫోటోలు: Flickr, Openverse, Wikimedia Commons — హక్కులు రచయితలవి.';

  @override
  String get showPhoto => 'ఫోటోను చూపించు';

  @override
  String get showBackground => 'నేపథ్యం చూపు';

  @override
  String get showHighLow => 'గరిష్ట/కనిష్ట ఉష్ణోగ్రతను చూపు';

  @override
  String get location => 'ప్రదేశం';

  @override
  String get openAppAddPlace => 'యాప్‌ను తెరిచి ఒక స్థలాన్ని జోడించండి.';

  @override
  String get createWidget => 'విడ్జెట్ సృష్టించు';

  @override
  String get noWidgets => 'మీ హోమ్ స్క్రీన్‌పై వాతావరణ విడ్జెట్‌ను చేర్చండి';

  @override
  String get widgetClock => 'గడియారంతో Pogoda';

  @override
  String get widgetEmpty => 'Pogoda యాప్‌ను తెరవండి';

  @override
  String get condSunny => 'ఎండగల';

  @override
  String get condClear => 'ప్రశాంతమైన';

  @override
  String get condMostlySunny => 'చాలామటుకు ఎండగల';

  @override
  String get condMostlyClear => 'చాలామటుకు ప్రశాంతమైన';

  @override
  String get condPartlyCloudy => 'పాక్షికంగా మేఘావృతం';

  @override
  String get condCloudy => 'మేఘావృతమైన';

  @override
  String get condFog => 'పొగమంచు';

  @override
  String get condRime => 'గడ్డకట్టే పొగమంచు';

  @override
  String get condLightDrizzle => 'తేలికపాటి జల్లులు';

  @override
  String get condDrizzle => 'చినుకుల జల్లు';

  @override
  String get condDenseDrizzle => 'దట్టమైన జల్లులు';

  @override
  String get condFreezingDrizzle => 'చల్లటి చినుకుల జల్లు';

  @override
  String get condLightRain => 'తేలికపాటి వర్షం';

  @override
  String get condRain => 'వర్షం';

  @override
  String get condHeavyRain => 'భారీవర్షం';

  @override
  String get condFreezingRain => 'చల్లని వర్షం';

  @override
  String get condLightSnow => 'తేలికపాటి మంచు';

  @override
  String get condSnow => 'మంచు';

  @override
  String get condHeavySnow => 'భారీ మంచు';

  @override
  String get condSnowGrains => 'మంచు రేణువులు';

  @override
  String get condLightShowers => 'వెదజల్లబడ్డ జల్లులు';

  @override
  String get condShowers => 'జల్లులు';

  @override
  String get condViolentShowers => 'భారీ జల్లులు';

  @override
  String get condLightSnowShowers => 'వెదజల్లబడ్డ మంచు జల్లులు';

  @override
  String get condSnowShowers => 'మంచు జల్లులు';

  @override
  String get condThunder => 'ఉరుముల తుఫానలు';

  @override
  String get condThunderHail => 'వడగళ్లతో కూడిన ఉరుములతో వర్షం';

  @override
  String get sumSunny => 'ఎండగల';

  @override
  String get sumMostlySunny => 'చాలామటుకు ఎండగల';

  @override
  String get sumMostlyClear => 'చాలామటుకు ప్రశాంతమైన';

  @override
  String get sumPartlyCloudy => 'పాక్షికంగా మేఘావృతం';
}
