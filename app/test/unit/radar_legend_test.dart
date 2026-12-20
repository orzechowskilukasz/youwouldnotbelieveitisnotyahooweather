import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/presentation/screens/map_screen.dart';

void main() {
  test('Marshall–Palmer rain rate to dBZ', () {
    expect(dbzForRain(1), closeTo(23.0, 0.1));
    expect(dbzForRain(3), closeTo(30.6, 0.1));
    expect(dbzForRain(12), closeTo(40.3, 0.1));
  });

  test('legend colours come from the radar scale', () {
    expect(radarColorAt(5), radarScale.first.$2);
    expect(radarColorAt(30), radarScale[4].$2);
    expect(radarColorAt(99), radarScale.last.$2);
    // 1 mm/h (23 dBZ) sits between the 20 and 25 dBZ blues.
    expect(radarColorAt(dbzForRain(1)).b, greaterThan(0.5));
  });
}
