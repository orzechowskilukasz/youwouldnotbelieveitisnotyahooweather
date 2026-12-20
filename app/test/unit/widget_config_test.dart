import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/domain/widget_config.dart';

void main() {
  test('defaults when nothing is stored', () {
    expect(WidgetConfig.fromMap(null), const WidgetConfig());
    expect(WidgetConfig.fromMap({}), const WidgetConfig());
  });

  test('round trip', () {
    const c = WidgetConfig(place: '52.23,21.01', photo: false, background: false, hiLo: false);
    expect(WidgetConfig.fromMap(c.toMap()), c);
  });

  test('bad values fall back to defaults', () {
    final c = WidgetConfig.fromMap({'place': '', 'photo': 'no', 'hilo': null});
    expect(c, const WidgetConfig());
  });

  test('copyWith can clear the place', () {
    const c = WidgetConfig(place: 'x');
    expect(c.copyWith(place: () => null).place, isNull);
    expect(c.copyWith(photo: false).place, 'x');
  });

  test('options per widget kind', () {
    expect(WidgetKind.parse('small')!.hasPhoto, isFalse);
    expect(WidgetKind.parse('small')!.hasBackground, isTrue);
    expect(WidgetKind.parse('4x2')!.hasHiLo, isTrue);
    expect(WidgetKind.parse('4x1')!.hasHiLo, isFalse);
    expect(WidgetKind.parse('nope'), isNull);
  });
}
