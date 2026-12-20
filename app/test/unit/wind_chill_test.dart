import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/domain/condition.dart';
import 'package:pogoda/domain/weather.dart';

CurrentWeather _now(double t, double wind) => CurrentWeather(
      time: DateTime(2026, 12, 20, 12),
      temperature: t,
      apparentTemperature: t,
      humidity: 80,
      condition: const Condition(3),
      isDay: true,
      windSpeed: wind,
      windDirection: 270,
      pressure: 1013,
      visibilityKm: 10,
      uvIndex: 0,
    );

void main() {
  test('wind chill matches the Environment Canada table', () {
    // -10 °C at 30 km/h → -19.5 °C (published table value -20).
    expect(_now(-10, 30).windChill, closeTo(-19.5, 0.1));
    expect(_now(0, 20).windChill, closeTo(-5.2, 0.1));
  });

  test('no wind chill when warm or calm', () {
    expect(_now(12, 40).windChill, isNull);
    expect(_now(-5, 3).windChill, isNull);
  });

  test('badge only when more than 10 °F (5.6 °C) colder', () {
    expect(_now(0, 20).notableWindChill, isNull); // 5.2 °C colder
    expect(_now(-10, 30).notableWindChill, closeTo(-19.5, 0.1));
  });
}
