import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:pogoda/core/units.dart';
import 'package:pogoda/domain/condition.dart';
import 'package:pogoda/l10n/l10n.dart';

void main() {
  tearDown(() => setL10n(lookupAppLocalizations(const Locale('pl'))));

  test('device languages resolve like Android resource folders', () {
    Locale r(List<Locale> l) => resolveAppLocale(l);
    expect(r(const [Locale('pl', 'PL')]), const Locale('pl'));
    expect(r(const [Locale('de', 'AT')]), const Locale('de'));
    expect(r(const [Locale('en', 'GB')]), const Locale('en', 'GB'));
    expect(r(const [Locale('en', 'US')]), const Locale('en'));
    expect(r(const [Locale('pt', 'PT')]), const Locale('pt', 'PT'));
    expect(r(const [Locale('pt', 'BR')]), const Locale('pt'));
    expect(r(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')]), const Locale('zh', 'TW'));
    expect(r(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'HK')]), const Locale('zh', 'HK'));
    expect(r(const [Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans', countryCode: 'CN')]), const Locale('zh'));
    expect(r(const [Locale('iw', 'IL')]), const Locale('he'));
    expect(r(const [Locale('in', 'ID')]), const Locale('id'));
    expect(r(const [Locale('no', 'NO')]), const Locale('nb'));
    // Unsupported first choice: the next preferred language, then English.
    expect(r(const [Locale('eu'), Locale('fr', 'FR')]), const Locale('fr'));
    expect(r(const [Locale('eu')]), const Locale('en'));
  });

  test('all 54 languages are supported', () {
    expect(AppLocalizations.supportedLocales.length, 54);
  });

  test('strings follow the language', () {
    setL10n(lookupAppLocalizations(const Locale('de')));
    expect(const Condition(0).description(isDay: true), 'Sonnig');
    expect(l10n.feelsLike, 'Gefühlt');
    expect(weekdayName(DateTime(2026, 12, 16)), 'Mittwoch');
    expect(Units.new.toString().isNotEmpty, true);
    setL10n(lookupAppLocalizations(const Locale('en')));
    expect(aqiDescription(10), 'Good');
    expect(l10n.windChill('-8°'), 'Windchill -8°');
  });
}
