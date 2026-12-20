// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get widgetSettings => '위젯 설정';

  @override
  String get currentLocation => '현재 위치';

  @override
  String get addCity => '도시 추가';

  @override
  String get editLocations => '위치 편집';

  @override
  String get myLocations => '내 위치';

  @override
  String get settings => '설정';

  @override
  String get noLocations => '위치를 선택하지 않았습니다';

  @override
  String get on => '사용함';

  @override
  String get off => '사용하지 않음';

  @override
  String deleteLocation(Object name) {
    return '삭제: $name';
  }

  @override
  String get searchHint => '도시 또는 우편번호 입력';

  @override
  String get noConnection => '연결되지 않음';

  @override
  String get close => '닫기';

  @override
  String get done => '완료';

  @override
  String get retry => '다시 시도';

  @override
  String get menu => '메뉴';

  @override
  String get tools => '도구';

  @override
  String get lowAccuracy => '위치 정확도 낮음';

  @override
  String get locationServicesOff => '위치 서비스 사용 안 함';

  @override
  String get locationRationale =>
      '날씨에서는 회원님 디바이스의 위치에 액세스해야 현재 회원님 위치의 일기예보를 제공할 수 있습니다';

  @override
  String get enableLocation => '위치 켜기';

  @override
  String get allow => '액세스 허용';

  @override
  String get removeCurrentLocation => '현재 위치 제거';

  @override
  String temperatureLabel(Object temp) {
    return '현재 온도: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return '오늘의 최고 온도: $high, 오늘의 최저 온도: $low';
  }

  @override
  String windChill(Object temp) {
    return '체감온도 $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, 출처: ';
  }

  @override
  String get poweredByOpenMeteo => '기상 데이터: Open-Meteo';

  @override
  String get forecast => '예보';

  @override
  String get forecastHeading => '예보 제목';

  @override
  String get fiveDays => '5일';

  @override
  String get tenDays => '10일';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. 높음: $high. 낮음: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. 높음: $high. 낮음: $low. 비가 올 확률: $pop퍼센트';
  }

  @override
  String get details => '세부사항';

  @override
  String get feelsLike => '체감온도';

  @override
  String get humidity => '습도';

  @override
  String get visibility => '시정';

  @override
  String get uvIndex => '자외선 지수';

  @override
  String get airQuality => '대기 질';

  @override
  String get uvLow => '낮음';

  @override
  String get uvModerate => '보통';

  @override
  String get uvHigh => '높음';

  @override
  String get uvVeryHigh => '매우 높음';

  @override
  String get uvExtreme => '매우 심함';

  @override
  String get aqiGood => '좋음';

  @override
  String get aqiFair => '양호';

  @override
  String get aqiModerate => '보통';

  @override
  String get aqiPoor => '나쁨';

  @override
  String get aqiVeryPoor => '매우 나쁨';

  @override
  String get aqiExtremelyPoor => '극히 나쁨';

  @override
  String todayForecast(Object text) {
    return '오늘 - $text';
  }

  @override
  String tonightForecast(Object text) {
    return '오늘 밤 - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return '최고 기온 $temp';
  }

  @override
  String summaryLow(Object temp) {
    return '최저 기온 $temp';
  }

  @override
  String get summaryWindLight => '약하고 방향이 바뀌는 바람.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return '$dir풍, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return '바람 $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return '강수 확률 $pop%.';
  }

  @override
  String get precipitation => '강수량';

  @override
  String get morning => '아침';

  @override
  String get afternoon => '오후';

  @override
  String get evening => '저녁';

  @override
  String get night => '밤';

  @override
  String get precipNext2h => '향후 2시간 강수:';

  @override
  String get windPressure => '풍속과 기압';

  @override
  String get wind => '바람';

  @override
  String get pressure => '기압계';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return '바람: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return '기압계: $value $unit.';
  }

  @override
  String get sunMoon => '해와 달';

  @override
  String sunLabel(Object rise, Object set) {
    return '일출: $rise. 일몰: $set';
  }

  @override
  String get moonPhase0 => '합삭';

  @override
  String get moonPhase1 => '초승';

  @override
  String get moonPhase2 => '상현';

  @override
  String get moonPhase3 => '상현망';

  @override
  String get moonPhase4 => '보름';

  @override
  String get moonPhase5 => '하현망';

  @override
  String get moonPhase6 => '하현';

  @override
  String get moonPhase7 => '그믐';

  @override
  String get map => '지도';

  @override
  String get mapHeading => '지도 제목';

  @override
  String get radar => '레이더';

  @override
  String get satellite => '위성';

  @override
  String get openFullMap => '지도를 전체 화면으로 열기';

  @override
  String get radarScale => '시간당 1~12밀리미터 강수 척도';

  @override
  String alertsTitle(Object place) {
    return '알림 – $place';
  }

  @override
  String alertSource(Object source) {
    return '출처: $source';
  }

  @override
  String get loadError => '날씨를 가져올 수 없습니다.\n인터넷 연결을 확인하세요.';

  @override
  String get openPhotoPage => '사진 페이지 열기';

  @override
  String get openOpenMeteo => 'Open-Meteo 웹사이트 열기';

  @override
  String get tempUnit => '단위';

  @override
  String get cellularLimits => '셀룰러 제공 데이터';

  @override
  String get version => '버전';

  @override
  String get dataWifiOnly => 'Wi-Fi 전용 - 셀룰러 데이터 없음';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB/일';
  }

  @override
  String get dataUnlimited => '셀룰러 데이터 무제한';

  @override
  String get cellularLimitsInfo => '모바일 데이터에서 배경 사진 다운로드를 제한합니다.';

  @override
  String get credits =>
      '기상 데이터: Open-Meteo.com (CC BY 4.0). 특보: MeteoAlarm / NWS. 지도: © OpenStreetMap, 레이더: RainViewer, 구름: EUMETSAT. 사진: Flickr, Openverse, Wikimedia Commons — 저작권은 각 저작자에게 있습니다.';

  @override
  String get showPhoto => '사진 표시';

  @override
  String get showBackground => '배경 표시';

  @override
  String get showHighLow => '최고/최저 온도 표시';

  @override
  String get location => '위치';

  @override
  String get openAppAddPlace => '앱을 열고 장소를 추가하세요.';

  @override
  String get createWidget => '위젯 만들기';

  @override
  String get noWidgets => '홈 화면에 날씨 위젯 추가';

  @override
  String get widgetClock => 'Pogoda 시계';

  @override
  String get widgetEmpty => 'Pogoda 앱을 여세요';

  @override
  String get condSunny => '화창함';

  @override
  String get condClear => '맑음';

  @override
  String get condMostlySunny => '대체로 화창함';

  @override
  String get condMostlyClear => '대체로 맑음';

  @override
  String get condPartlyCloudy => '부분적으로 흐림';

  @override
  String get condCloudy => '흐림';

  @override
  String get condFog => '안개';

  @override
  String get condRime => '어는 안개';

  @override
  String get condLightDrizzle => '약한 이슬비';

  @override
  String get condDrizzle => '이슬비';

  @override
  String get condDenseDrizzle => '짙은 이슬비';

  @override
  String get condFreezingDrizzle => '얼어붙을 듯한 이슬비';

  @override
  String get condLightRain => '약한 비';

  @override
  String get condRain => '비';

  @override
  String get condHeavyRain => '폭우';

  @override
  String get condFreezingRain => '얼어붙을 듯한 비';

  @override
  String get condLightSnow => '약한 눈';

  @override
  String get condSnow => '눈';

  @override
  String get condHeavySnow => '폭설';

  @override
  String get condSnowGrains => '쌀알눈';

  @override
  String get condLightShowers => '산발적 소나기';

  @override
  String get condShowers => '소나기';

  @override
  String get condViolentShowers => '강한 소나기';

  @override
  String get condLightSnowShowers => '산발적 눈';

  @override
  String get condSnowShowers => '간헐적으로 내리는 눈';

  @override
  String get condThunder => '뇌우';

  @override
  String get condThunderHail => '우박을 동반한 뇌우';

  @override
  String get sumSunny => '화창함';

  @override
  String get sumMostlySunny => '대체로 화창함';

  @override
  String get sumMostlyClear => '대체로 맑음';

  @override
  String get sumPartlyCloudy => '부분적으로 흐림';
}
