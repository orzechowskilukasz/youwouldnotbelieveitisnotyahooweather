// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get widgetSettings => 'Cài đặt Widget';

  @override
  String get currentLocation => 'Vị trí hiện tại';

  @override
  String get addCity => 'Thêm thành phố';

  @override
  String get editLocations => 'Chỉnh sửa vị trí';

  @override
  String get myLocations => 'Vị trí của tôi';

  @override
  String get settings => 'Cài đặt';

  @override
  String get noLocations => 'Không vị trí nào được chọn';

  @override
  String get on => 'Đang bật';

  @override
  String get off => 'Đang tắt';

  @override
  String deleteLocation(Object name) {
    return 'Xóa: $name';
  }

  @override
  String get searchHint => 'Nhập thành phố hoặc mã ZIP';

  @override
  String get noConnection => 'Không có kết nối';

  @override
  String get close => 'Đóng';

  @override
  String get done => 'Xong';

  @override
  String get retry => 'Thử lại';

  @override
  String get menu => 'Menu';

  @override
  String get tools => 'Công cụ';

  @override
  String get lowAccuracy => 'Thông tin vị trí có độ chính xác thấp';

  @override
  String get locationServicesOff => 'Dịch vụ vị trí đã bị tắt';

  @override
  String get locationRationale =>
      'Ứng dụng Thời tiết cần truy cập vị trí của thiết bị của bạn để cung cấp dự báo địa phương';

  @override
  String get enableLocation => 'Bật Vị trí';

  @override
  String get allow => 'Cho phép truy cập';

  @override
  String get removeCurrentLocation => 'Xóa Vị trí hiện tại';

  @override
  String temperatureLabel(Object temp) {
    return 'Nhiệt độ hiện tại: $temp';
  }

  @override
  String highLowLabel(Object high, Object low) {
    return 'Nhiệt độ cao nhất hôm nay: $high, Nhiệt độ thấp nhất hôm nay: $low';
  }

  @override
  String windChill(Object temp) {
    return 'Gió rét $temp';
  }

  @override
  String photoCredit(Object author) {
    return '© $author, nguồn: ';
  }

  @override
  String get poweredByOpenMeteo => 'Dữ liệu thời tiết: Open-Meteo';

  @override
  String get forecast => 'Dự báo';

  @override
  String get forecastHeading => 'Tiêu đề dự báo';

  @override
  String get fiveDays => '5n';

  @override
  String get tenDays => '10n';

  @override
  String dailyLabel(Object day, Object condition, Object high, Object low) {
    return '$day. $condition. Cao nhất: $high. Thấp nhất: $low';
  }

  @override
  String dailyLabelPop(
    Object day,
    Object condition,
    Object high,
    Object low,
    Object pop,
  ) {
    return '$day. $condition. Cao nhất: $high. Thấp nhất: $low. Khả năng mưa: $pop phần trăm';
  }

  @override
  String get details => 'Chi tiết';

  @override
  String get feelsLike => 'Nhiệt độ cảm giác';

  @override
  String get humidity => 'Độ ẩm';

  @override
  String get visibility => 'Tầm nhìn';

  @override
  String get uvIndex => 'Chỉ số UV';

  @override
  String get airQuality => 'Chất lượng không khí';

  @override
  String get uvLow => 'Thấp';

  @override
  String get uvModerate => 'Vừa phải';

  @override
  String get uvHigh => 'Cao';

  @override
  String get uvVeryHigh => 'Rất cao';

  @override
  String get uvExtreme => 'Cực cao';

  @override
  String get aqiGood => 'Tốt';

  @override
  String get aqiFair => 'Khá';

  @override
  String get aqiModerate => 'Trung bình';

  @override
  String get aqiPoor => 'Kém';

  @override
  String get aqiVeryPoor => 'Rất kém';

  @override
  String get aqiExtremelyPoor => 'Cực kỳ kém';

  @override
  String todayForecast(Object text) {
    return 'Hôm nay - $text';
  }

  @override
  String tonightForecast(Object text) {
    return 'Tối nay - $text';
  }

  @override
  String summaryHigh(Object temp) {
    return 'cao nhất $temp';
  }

  @override
  String summaryLow(Object temp) {
    return 'Thấp nhất $temp';
  }

  @override
  String get summaryWindLight => 'Gió nhẹ, hướng thay đổi.';

  @override
  String summaryWindFrom(Object dir, Object low, Object high, Object unit) {
    return 'Gió hướng $dir, $low–$high $unit.';
  }

  @override
  String summaryWind(Object low, Object high, Object unit) {
    return 'Gió $low–$high $unit.';
  }

  @override
  String summaryPop(Object pop) {
    return 'Khả năng có mưa $pop%.';
  }

  @override
  String get precipitation => 'Lượng mưa';

  @override
  String get morning => 'Sáng';

  @override
  String get afternoon => 'Chiều';

  @override
  String get evening => 'Tối';

  @override
  String get night => 'Đêm';

  @override
  String get precipNext2h => 'Lượng mưa trong 2 giờ tới:';

  @override
  String get windPressure => 'Gió & Áp suất';

  @override
  String get wind => 'Gió';

  @override
  String get pressure => 'Khí áp kế';

  @override
  String windLabel(Object speed, Object unit, Object dir) {
    return 'Gió: $speed $unit $dir.';
  }

  @override
  String pressureLabel(Object value, Object unit) {
    return 'Khí áp kế: $value $unit.';
  }

  @override
  String get sunMoon => 'Mặt trời & Mặt trăng';

  @override
  String sunLabel(Object rise, Object set) {
    return 'Mặt trời mọc: $rise. Mặt trời lặn: $set';
  }

  @override
  String get moonPhase0 => 'Trăng mới';

  @override
  String get moonPhase1 => 'Trăng lưỡi liềm đầu tháng';

  @override
  String get moonPhase2 => 'Tuần trăng Đầu tiên';

  @override
  String get moonPhase3 => 'Trăng khuyết đầu tháng';

  @override
  String get moonPhase4 => 'Trăng Tròn';

  @override
  String get moonPhase5 => 'Trăng khuyết cuối tháng';

  @override
  String get moonPhase6 => 'Tuần trăng thứ ba';

  @override
  String get moonPhase7 => 'Trăng lưỡi liềm cuối tháng';

  @override
  String get map => 'Bản đồ';

  @override
  String get mapHeading => 'Tiêu đề bản đồ';

  @override
  String get radar => 'Ra-đa';

  @override
  String get satellite => 'Vệ tinh';

  @override
  String get openFullMap => 'Mở bản đồ toàn màn hình';

  @override
  String get radarScale => 'Thang lượng mưa từ 1 đến 12 milimét mỗi giờ';

  @override
  String alertsTitle(Object place) {
    return 'Cảnh báo – $place';
  }

  @override
  String alertSource(Object source) {
    return 'Nguồn: $source';
  }

  @override
  String get loadError =>
      'Không thể tải thời tiết.\nHãy kiểm tra kết nối internet.';

  @override
  String get openPhotoPage => 'Mở trang ảnh';

  @override
  String get openOpenMeteo => 'Mở trang web Open-Meteo';

  @override
  String get tempUnit => 'Đơn vị';

  @override
  String get cellularLimits => 'Giới hạn dữ liệu di động';

  @override
  String get version => 'Phiên bản';

  @override
  String get dataWifiOnly => 'Chỉ Wi-Fi - Không có dữ liệu di động';

  @override
  String dataPerDay(Object mb) {
    return '${mb}MB mỗi ngày';
  }

  @override
  String get dataUnlimited => 'Dữ liệu di động không giới hạn';

  @override
  String get cellularLimitsInfo => 'Giới hạn tải ảnh nền qua dữ liệu di động.';

  @override
  String get credits =>
      'Dữ liệu thời tiết: Open-Meteo.com (CC BY 4.0). Cảnh báo: MeteoAlarm / NWS. Bản đồ: © OpenStreetMap, radar: RainViewer, mây: EUMETSAT. Ảnh: Flickr, Openverse, Wikimedia Commons — bản quyền thuộc về tác giả.';

  @override
  String get showPhoto => 'Hiển thị ảnh';

  @override
  String get showBackground => 'Hiển thị nền';

  @override
  String get showHighLow => 'Hiển thị nhiệt độ Cao nhất/Thấp nhất';

  @override
  String get location => 'Vị trí';

  @override
  String get openAppAddPlace => 'Mở ứng dụng và thêm một địa điểm.';

  @override
  String get createWidget => 'Tạo tiện ích';

  @override
  String get noWidgets => 'Thêm tiện ích thời tiết vào màn hình chính của bạn';

  @override
  String get widgetClock => 'Pogoda kèm đồng hồ';

  @override
  String get widgetEmpty => 'Mở ứng dụng Pogoda';

  @override
  String get condSunny => 'Trời nắng';

  @override
  String get condClear => 'Trời trong';

  @override
  String get condMostlySunny => 'Trời nắng vừa';

  @override
  String get condMostlyClear => 'Trời quang';

  @override
  String get condPartlyCloudy => 'Có nơi có mây';

  @override
  String get condCloudy => 'Nhiều mây';

  @override
  String get condFog => 'Sương mù';

  @override
  String get condRime => 'Sương mù đóng băng';

  @override
  String get condLightDrizzle => 'Mưa phùn nhẹ';

  @override
  String get condDrizzle => 'Mưa phùn';

  @override
  String get condDenseDrizzle => 'Mưa phùn dày';

  @override
  String get condFreezingDrizzle => 'Mưa phùn rét buốt';

  @override
  String get condLightRain => 'Mưa nhẹ';

  @override
  String get condRain => 'Mưa';

  @override
  String get condHeavyRain => 'Mưa lớn';

  @override
  String get condFreezingRain => 'Mưa rét buốt';

  @override
  String get condLightSnow => 'Tuyết nhẹ';

  @override
  String get condSnow => 'Có tuyết';

  @override
  String get condHeavySnow => 'Tuyết dày';

  @override
  String get condSnowGrains => 'Hạt tuyết';

  @override
  String get condLightShowers => 'Mưa rào rải rác';

  @override
  String get condShowers => 'Mưa rào';

  @override
  String get condViolentShowers => 'Mưa rào dữ dội';

  @override
  String get condLightSnowShowers => 'Mưa tuyết rải rác';

  @override
  String get condSnowShowers => 'Mưa tuyết';

  @override
  String get condThunder => 'Mưa giông';

  @override
  String get condThunderHail => 'Dông kèm mưa đá';

  @override
  String get sumSunny => 'Trời nắng';

  @override
  String get sumMostlySunny => 'Trời nắng vừa';

  @override
  String get sumMostlyClear => 'Trời quang';

  @override
  String get sumPartlyCloudy => 'Có nơi có mây';
}
