import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/data/api/observation_api.dart';
import 'package:pogoda/data/api/open_meteo_api.dart';
import 'package:pogoda/domain/condition.dart';
import 'package:pogoda/domain/observation.dart';
import 'package:pogoda/domain/weather.dart';

import 'forecast_fixture.dart';

void main() {
  final now = DateTime.utc(2026, 12, 16, 11, 0);
  int ts(DateTime t) => t.millisecondsSinceEpoch ~/ 1000;

  group('METAR selection', () {
    Map<String, dynamic> report(String id, double lat, double lon, {int ageMin = 20, num? temp = 3, num? elev}) => {
          'icaoId': id,
          'obsTime': ts(now.subtract(Duration(minutes: ageMin))),
          'temp': temp,
          'dewp': 1,
          'wdir': 'VRB',
          'wspd': 10,
          'visib': '6+',
          'altim': 1021,
          'lat': lat,
          'lon': lon,
          'elev': elev,
        };

    test('nearest fresh station wins; units converted', () {
      final o = ObservationApi.pickNearest([
        report('FAR', 50.30, 19.80, temp: 9),
        report('EPKK', 50.08, 19.80),
        report('OLD', 50.06, 19.94, ageMin: 200, temp: 15),
      ], 50.06, 19.94, now)!;
      expect(o.station, 'EPKK');
      expect(o.temperature, 3);
      expect(o.windKmh, closeTo(18.52, 1e-9));
      expect(o.windDirection, isNull); // "VRB"
      expect(o.visibilityKm, isNull); // "6+"
      expect(o.pressure, 1021);
      expect(o.distanceKm, lessThan(15));
    });

    test('nothing within 35 km or no temperature → null', () {
      expect(ObservationApi.pickNearest([report('FAR', 51.0, 19.94)], 50.06, 19.94, now), isNull);
      expect(ObservationApi.pickNearest([report('X', 50.07, 19.94, temp: null)], 50.06, 19.94, now), isNull);
    });

    test('stations at a very different height are skipped', () {
      // Kasprowy Wierch (1987 m): Poprad airport (693 m) is closest but sits
      // in the valley; a farther station near the summit's height wins.
      const lat = 49.232, lon = 19.982;
      final o = ObservationApi.pickNearest([
        report('LZTT', 49.068, 20.25, temp: 6, elev: 693),
        report('HIGH', 49.40, 19.80, temp: 1, elev: 1850),
      ], lat, lon, now, placeElevation: 1987)!;
      expect(o.station, 'HIGH');
      expect(o.elevation, 1850);
      expect(
        ObservationApi.pickNearest([report('LZTT', 49.068, 20.25, elev: 693)], lat, lon, now, placeElevation: 1987),
        isNull,
      );
    });

    test('small height differences and unknown heights are fine', () {
      // Kraków centre (~219 m) and Balice airport (237 m).
      expect(
        ObservationApi.pickNearest([report('EPKK', 50.078, 19.797, elev: 237)], 50.06, 19.94, now, placeElevation: 219)
            ?.station,
        'EPKK',
      );
      expect(ObservationApi.pickNearest([report('EPKK', 50.078, 19.797)], 50.06, 19.94, now, placeElevation: 219),
          isNotNull);
      expect(ObservationApi.pickNearest([report('EPKK', 50.078, 19.797, elev: 237)], 50.06, 19.94, now), isNotNull);
    });

    test('station height survives the cache', () {
      final o = Observation(station: 'X', timeUtc: now, distanceKm: 1, temperature: 3, elevation: 693);
      final back = Observation.fromJson(o.toJson());
      expect(back.elevation, 693);
      expect(back.suitsElevation(1987), isFalse);
      expect(back.suitsElevation(800), isTrue);
    });

    test('humidity from dew point (Magnus)', () {
      final o = Observation(station: 'X', timeUtc: now, distanceKm: 1, temperature: 3, dewpoint: 1);
      expect(o.humidity, inInclusiveRange(86, 88));
    });
  });

  test('observation replaces current values and lifts today\'s max', () {
    final f = OpenMeteoApi.parseForecast(forecastJson(), now);
    final o = Observation(station: 'EPKK', timeUtc: now, distanceKm: 10, temperature: 7.0, windKmh: 20, pressure: 1030);
    final g = f.withObservation(o);
    expect(g.current.temperature, 7.0);
    expect(g.current.apparentTemperature, closeTo(f.current.apparentTemperature + 5.6, 1e-9));
    expect(g.current.pressure, 1030);
    expect(g.today.max, 7.0);
    expect(g.daily[1].max, f.daily[1].max);
  });

  group('overnight low', () {
    HourlyPoint h(DateTime t, double temp) => HourlyPoint(
          time: t,
          temperature: temp,
          condition: const Condition(0),
          isDay: false,
          precipitationProbability: 0,
          pressure: 1000,
        );

    test('min of 19:00 … 07:00 next day', () {
      final hours = [
        for (var i = 0; i < 48; i++)
          h(DateTime(2026, 12, 16).add(Duration(hours: i)), i == 14 ? -9 : (i == 27 ? -2.3 : 5)),
      ];
      // -9 at 14:00 is daytime and ignored; -2.3 at 03:00 next day counts.
      expect(OpenMeteoApi.overnightLow(DateTime(2026, 12, 16), hours), -2.3);
    });

    test('needs most of the night', () {
      final hours = [for (var i = 0; i < 22; i++) h(DateTime(2026, 12, 16).add(Duration(hours: i)), 1)];
      expect(OpenMeteoApi.overnightLow(DateTime(2026, 12, 16), hours), isNull);
    });
  });

  test('near-term steps take the hourly chance, raised for real precipitation', () {
    final hourly = [
      HourlyPoint(
        time: DateTime(2026, 12, 16, 12),
        temperature: 1,
        condition: const Condition(61),
        isDay: true,
        precipitationProbability: 10,
        pressure: 1000,
      ),
    ];
    final steps = OpenMeteoApi.parseNearTerm({
      'time': ['2026-12-16T12:00', '2026-12-16T12:15', '2026-12-16T13:00'],
      'precipitation': [0.0, 0.4, null],
      'snowfall': [0.0, 0.0, 0.0],
    }, hourly);
    expect(steps.map((s) => s.probability), [10, 30, 0]);
    expect(steps[1].precipitation, 0.4);
  });
}
