import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/core/astronomy.dart';
import 'package:pogoda/core/units.dart';
import 'package:pogoda/domain/condition.dart';
import 'package:pogoda/domain/settings.dart';

void main() {
  const c = Units(TempUnit.celsius);
  const f = Units(TempUnit.fahrenheit);

  test('temperature', () {
    expect(c.deg(-0.4), '0°');
    expect(c.deg(21.6), '22°');
    expect(f.deg(0), '32°');
    expect(f.deg(-40), '-40°');
  });

  test('speed, distance, pressure', () {
    expect(c.speed(20), 20);
    expect(f.speed(16.09344), 10);
    expect(c.distance(24.1), '24 km');
    expect(c.distance(2.4), '2 km');
    expect(c.distance(0.4), '0,4 km');
    expect(c.distance(null), '--');
    expect(f.distance(16.09344), '10 mi');
    expect(c.pressureValue(1013.25), '1013');
    expect(f.pressureValue(1013.25), '29,92');
    expect(c.pressureUnit, 'mBar');
    expect(f.speedUnit, 'mph');
  });

  test('compass', () {
    expect(compass(0), 'N');
    expect(compass(359), 'N');
    expect(compass(45), 'NE');
    expect(compass(202), 'SSW');
    expect(compass(-90), 'W');
  });

  test('UV and AQI bands', () {
    expect(uvDescription(0.4), 'Niski');
    expect(uvDescription(5.9), 'Umiarkowany');
    expect(uvDescription(11), 'Ekstremalny');
    expect(aqiDescription(20), 'Dobra');
    expect(aqiDescription(55), 'Umiarkowana');
    expect(aqiDescription(150), 'Skrajnie słaba');
  });

  test('Polish weekday and clock', () {
    expect(weekdayName(DateTime(2026, 12, 16)), 'środa');
    expect(weekdayShort(DateTime(2026, 12, 16)), 'śr');
    expect(hhmm(DateTime(2026, 1, 1, 7, 5)), '07:05');
    expect(hmm(DateTime(2026, 1, 1, 7, 5)), '7:05');
  });

  test('moon phase', () {
    // Full moon 2026-12-24 01:28 UTC, new moon 2026-12-09 00:52 UTC.
    expect(moonPhaseIndex(DateTime.utc(2026, 12, 24, 1)), 4);
    expect(moonPhaseIndex(DateTime.utc(2026, 12, 9, 1)), 0);
    expect(moonIllumination(DateTime.utc(2026, 12, 24, 1)), greaterThan(0.98));
  });

  test('conditions', () {
    expect(const Condition(0).description(isDay: true), 'Słonecznie');
    expect(const Condition(0).description(isDay: false), 'Bezchmurnie');
    expect(const Condition(45).icon, IconKind.fog);
    expect(const Condition(75).mood, PhotoMood.snow);
    expect(const Condition(96).mood, PhotoMood.storm);
    expect(const Condition(63).mood, PhotoMood.rain);
    expect(const Condition(1234).icon, IconKind.cloudy);
  });
}
