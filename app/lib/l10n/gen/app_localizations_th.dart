// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get widgetSettings => 'การตั้งค่าวิดเจ็ต';

  @override
  String get currentLocation => 'ตำแหน่งปัจจุบัน';

  @override
  String get addCity => 'เพิ่มเมือง';

  @override
  String get editLocations => 'แก้ไขสถานที่';

  @override
  String get myLocations => 'ตำแหน่งของฉัน';

  @override
  String get settings => 'การตั้งค่า';

  @override
  String get noLocations => 'ไม่ได้เลือกตำแหน่ง';

  @override
  String get on => 'เปิด';

  @override
  String get off => 'ปิด';

  @override
  String deleteLocation(Object name) {
    return 'ลบ: $name';
  }

  @override
  String get searchHint => 'ใส่ชื่อเมืองหรือรหัสไปรษณีย์';

  @override
  String get noConnection => 'ไม่มีการเชื่อมต่อ';

  @override
  String get close => 'ปิด';

  @override
  String get done => 'เสร็จ';

  @override
  String get retry => 'ลองใหม่';

  @override
  String get menu => 'เมนู';

  @override
  String get tools => 'เครื่องมือ';

  @override
  String get lowAccuracy => 'สถานที่มีความแม่นยำต่ำ';

  @override
  String get locationServicesOff => 'บริการตำแหน่งถูกปิดอยู่';

  @override
  String get locationRationale =>
      'สภาพอากาศต้องการเข้าถึงตำแหน่งของอุปกรณ์ของคุณเพื่อที่จะเสนอพยากรณ์อากาศให้กับคุณ';

  @override
  String get enableLocation => 'เปิดการใช้งานการระบุตำแหน่ง';

  @override
  String get allow => 'อนุญาติการเข้าถึง';

  @override
  String get removeCurrentLocation => 'ลบตำแหน่งปัจจุบัน';

  @override
  String temperatureLabel(Object temp) {
    return 'อุณหภูมิปัจจุบัน: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'สูงสุดของวันนี้: $high, ต่ำสุดของวันนี้: $low';
  }

  @override
  String windChill(Object temp) {
    return 'ลมหนาว $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, แหล่งที่มา: ';
  }

  @override
  String get poweredByOpenMeteo => 'ข้อมูลสภาพอากาศ: Open-Meteo';

  @override
  String get forecast => 'พยากรณ์';

  @override
  String get forecastHeading => 'หัวข้อการพยากรณ์อากาศ';

  @override
  String get fiveDays => '5วัน';

  @override
  String get tenDays => '10วัน';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition สูง: $high ต่ำ: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition สูง: $high ต่ำ: $low โอกาสเกิดฝน/หิมะ: $pop เปอร์เซ็นต์';
  }

  @override
  String get details => 'รายละเอียด';

  @override
  String get feelsLike => 'รู้สึกเหมือน';

  @override
  String get humidity => 'ความชื้น';

  @override
  String get visibility => 'การมองเห็น';

  @override
  String get uvIndex => 'ดัชนีรังสียูวี';

  @override
  String get airQuality => 'คุณภาพอากาศ';

  @override
  String get uvLow => 'ต่ำ';

  @override
  String get uvModerate => 'ปานกลาง';

  @override
  String get uvHigh => 'สูง';

  @override
  String get uvVeryHigh => 'สูงมาก';

  @override
  String get uvExtreme => 'สูงสุด';

  @override
  String get aqiGood => 'ดี';

  @override
  String get aqiFair => 'ค่อนข้างดี';

  @override
  String get aqiModerate => 'ปานกลาง';

  @override
  String get aqiPoor => 'แย่';

  @override
  String get aqiVeryPoor => 'แย่มาก';

  @override
  String get aqiExtremelyPoor => 'แย่ที่สุด';

  @override
  String todayForecast(Object text) {
    return 'วันนี้ - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'คืนนี้ - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'อุณหภูมิสูงสุด $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'อุณหภูมิต่ำสุด $temp';
  }

  @override
  String get summaryWindLight => 'ลมอ่อน ทิศทางแปรปรวน';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'ลมจากทิศ $dir $low–$high $unit';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'ลม $low–$high $unit';
  }

  @override
  String summaryPop(Object pop) {
    return 'โอกาสเกิดฝน $pop%';
  }

  @override
  String get precipitation => 'ฝน/หิมะ';

  @override
  String get morning => 'ช่วงเช้า';

  @override
  String get afternoon => 'ช่วงบ่าย';

  @override
  String get evening => 'ช่วงเย็น';

  @override
  String get night => 'กลางคืน';

  @override
  String get precipNext2h => 'ปริมาณฝนใน 2 ชั่วโมงข้างหน้า:';

  @override
  String get windPressure => 'ลม & ความกดอากาศ';

  @override
  String get wind => 'ลม';

  @override
  String get pressure => 'บาโรมิเตอร์';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'ลม: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'บาโรมิเตอร์ $value $unit.';
  }

  @override
  String get sunMoon => 'ดวงอาทิตย์ & ดวงจันทร์';

  @override
  String sunLabel(Object rise, Object set) {
    return 'อาทิตย์ขึ้น: $rise อาทิตย์ตก: $set';
  }

  @override
  String get moonPhase0 => 'เดือนมืด';

  @override
  String get moonPhase1 => 'ข้างขึ้นเสี้ยว';

  @override
  String get moonPhase2 => 'ขึ้นครึ่งดวง';

  @override
  String get moonPhase3 => 'ข้างขึ้นค่อนดวง';

  @override
  String get moonPhase4 => 'จันทร์เต็มดวง';

  @override
  String get moonPhase5 => 'ข้างแรมค่อนดวง';

  @override
  String get moonPhase6 => 'แรมครึ่งดวง';

  @override
  String get moonPhase7 => 'ข้างแรมเสี้ยว';

  @override
  String get map => 'แผนที่';

  @override
  String get mapHeading => 'หัวข้อแผนที่';

  @override
  String get radar => 'เรดาร์';

  @override
  String get satellite => 'ดาวเทียม';

  @override
  String get openFullMap => 'เปิดแผนที่แบบเต็มหน้าจอ';

  @override
  String get radarScale => 'มาตราส่วนปริมาณฝน 1 ถึง 12 มิลลิเมตรต่อชั่วโมง';

  @override
  String alertsTitle(Object place) {
    return 'คำเตือน – $place';
  }

  @override
  String alertSource(Object source) {
    return 'แหล่งที่มา: $source';
  }

  @override
  String get loadError =>
      'ไม่สามารถดึงข้อมูลสภาพอากาศได้\nโปรดตรวจสอบการเชื่อมต่ออินเทอร์เน็ต';

  @override
  String get openPhotoPage => 'เปิดหน้ารูปภาพ';

  @override
  String get openOpenMeteo => 'เปิดเว็บไซต์ Open-Meteo';

  @override
  String get tempUnit => 'หน่วย';

  @override
  String get cellularLimits => 'ขีดจำกัดข้อมูลมือถือ';

  @override
  String get version => 'เวอร์ชั่น';

  @override
  String get dataWifiOnly => 'Wi-Fi เท่านั้น - ไม่ใช้ข้อมูลมือถือ';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB ต่อวัน';
  }

  @override
  String get dataUnlimited => 'ข้อมูลมือถือไม่จำกัด';

  @override
  String get cellularLimitsInfo =>
      'จำกัดการดาวน์โหลดรูปพื้นหลังผ่านเครือข่ายมือถือ';

  @override
  String get credits =>
      'ข้อมูลสภาพอากาศ: Open-Meteo.com (CC BY 4.0). การแจ้งเตือน: MeteoAlarm / NWS. แผนที่: © OpenStreetMap, เรดาร์: RainViewer, เมฆ: EUMETSAT. รูปภาพ: Flickr, Openverse, Wikimedia Commons — ลิขสิทธิ์เป็นของเจ้าของผลงาน';

  @override
  String get showPhoto => 'แสดงรูปภาพ';

  @override
  String get showBackground => 'แสดงพื้นหลัง';

  @override
  String get showHighLow => 'แสดงอุณหภูมิสูงสุด/ต่ำสุด';

  @override
  String get location => 'สถานที่';

  @override
  String get openAppAddPlace => 'เปิดแอปแล้วเพิ่มสถานที่';

  @override
  String get createWidget => 'สร้างวิดเจ็ต';

  @override
  String get noWidgets => 'เพิ่มวิดเจ็ตอากาศ​ไปที่หน้าจอหลัก';

  @override
  String get widgetClock => 'Pogoda พร้อมนาฬิกา';

  @override
  String get widgetEmpty => 'เปิดแอป Pogoda';

  @override
  String get condSunny => 'แดดจ้า';

  @override
  String get condClear => 'แจ่มใส';

  @override
  String get condMostlySunny => 'มีแดดจัดเป็นส่วนมาก';

  @override
  String get condMostlyClear => 'อากาศแจ่มใสเป็นส่วนใหญ่';

  @override
  String get condPartlyCloudy => 'มีเมฆมากเป็นบางส่วน';

  @override
  String get condCloudy => 'เมฆมาก';

  @override
  String get condFog => 'หมอก';

  @override
  String get condRime => 'หมอกเยือกแข็ง';

  @override
  String get condLightDrizzle => 'ฝนปรอยเล็กน้อย';

  @override
  String get condDrizzle => 'ฝนปรอย';

  @override
  String get condDenseDrizzle => 'ฝนปรอยหนาแน่น';

  @override
  String get condFreezingDrizzle => 'ละอองฝนเย็นจัด';

  @override
  String get condLightRain => 'ฝนเล็กน้อย';

  @override
  String get condRain => 'ฝนตก';

  @override
  String get condHeavyRain => 'ฝนตกหนัก';

  @override
  String get condFreezingRain => 'ฝนเย็นจัด';

  @override
  String get condLightSnow => 'หิมะเล็กน้อย';

  @override
  String get condSnow => 'หิมะ';

  @override
  String get condHeavySnow => 'หิมะตกหนัก';

  @override
  String get condSnowGrains => 'เกล็ดหิมะ';

  @override
  String get condLightShowers => 'ฝนตกกระจาย';

  @override
  String get condShowers => 'ฝนตกปรอยๆ';

  @override
  String get condViolentShowers => 'ฝนตกหนักเป็นพัก ๆ';

  @override
  String get condLightSnowShowers => 'หิมะตกกระจาย';

  @override
  String get condSnowShowers => 'หิมะตกปรอยๆ';

  @override
  String get condThunder => 'พายุฝนฟ้าคะนอง';

  @override
  String get condThunderHail => 'พายุฝนฟ้าคะนองพร้อมลูกเห็บ';

  @override
  String get sumSunny => 'แดดจ้า';

  @override
  String get sumMostlySunny => 'มีแดดจัดเป็นส่วนมาก';

  @override
  String get sumMostlyClear => 'อากาศแจ่มใสเป็นส่วนใหญ่';

  @override
  String get sumPartlyCloudy => 'มีเมฆมากเป็นบางส่วน';
}
