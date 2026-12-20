import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/data/api/open_meteo_api.dart';

import 'forecast_fixture.dart';

void main() {
  final fetched = DateTime.utc(2026, 12, 16, 11, 0);

  group('parseForecast', () {
    final f = OpenMeteoApi.parseForecast(forecastJson(), fetched, aqi: 33);

    test('current conditions', () {
      expect(f.current.temperature, 1.4);
      expect(f.current.apparentTemperature, -2.6);
      expect(f.current.humidity, 91);
      expect(f.current.condition.code, 3);
      expect(f.current.isDay, isTrue);
      expect(f.current.windDirection, 225);
      expect(f.current.visibilityKm, closeTo(2.4, 1e-9));
      expect(f.europeanAqi, 33);
    });

    test('drops past days and null hours', () {
      expect(f.daily.first.date, DateTime(2026, 12, 16));
      expect(f.daily, hasLength(2));
      expect(f.hourly, hasLength(72 - 1));
    });

    test('daily fields', () {
      final d = f.today;
      expect(d.max, 6.2);
      // The night's low (16 Dec 19:00 … 17 Dec 07:00), not the calendar-day min.
      expect(d.min, 4.3);
      expect(d.precipitationProbability, 97);
      expect(d.sunrise, DateTime(2026, 12, 16, 7, 32));
      expect(d.sunset, DateTime(2026, 12, 16, 15, 41));
    });

    test('offset and zone', () {
      expect(f.utcOffset, const Duration(hours: 1));
      expect(f.timezoneAbbreviation, 'CET');
      expect(f.localNow(DateTime.utc(2026, 12, 16, 23, 30)), DateTime(2026, 12, 17, 0, 30));
    });
  });

  group('tzAbbreviation', () {
    String tz(String zone, String given, int minutes, DateTime now) =>
        OpenMeteoApi.tzAbbreviation(zone, given, Duration(minutes: minutes), now: now);
    final winter = DateTime.utc(2026, 12, 16, 12);
    final summer = DateTime.utc(2026, 7, 1, 12);

    test('keeps real abbreviations', () {
      expect(tz('Asia/Tokyo', 'JST', 540, winter), 'JST');
      expect(tz('UTC', 'GMT', 0, winter), 'GMT');
    });

    test('Europe', () {
      expect(tz('Europe/Warsaw', 'GMT+1', 60, winter), 'CET');
      expect(tz('Europe/Warsaw', 'GMT+2', 120, summer), 'CEST');
      expect(tz('Europe/London', 'GMT', 0, winter), 'GMT');
      expect(tz('Europe/London', 'GMT+1', 60, summer), 'BST');
      expect(tz('Europe/Helsinki', 'GMT+2', 120, winter), 'EET');
      expect(tz('Europe/Lisbon', 'GMT+1', 60, summer), 'WEST');
    });

    test('North America', () {
      expect(tz('America/Los_Angeles', 'GMT-8', -480, winter), 'PST');
      expect(tz('America/Los_Angeles', 'GMT-7', -420, summer), 'PDT');
      expect(tz('America/New_York', 'GMT-4', -240, summer), 'EDT');
      expect(tz('America/Anchorage', 'GMT-9', -540, winter), 'AKST');
      expect(tz('America/Phoenix', 'GMT-7', -420, summer), 'MST');
      expect(tz('Pacific/Honolulu', 'GMT-10', -600, summer), 'HST');
    });

    test('falls back to the given text', () {
      expect(tz('Asia/Kolkata', 'GMT+5:30', 330, winter), 'GMT+5:30');
    });
  });
}
