import 'dart:ui';

import 'package:intl/intl.dart';

import 'gen/app_localizations.dart';

export 'gen/app_localizations.dart';

/// The app's strings in the current language. Set by the MaterialApp
/// builder (follows the device language); code that runs without a widget
/// tree (background refresh, summaries) gets the device language directly.
AppLocalizations get l10n => _current ??= _forDevice();
AppLocalizations? _current;

/// Called from the MaterialApp builder whenever the resolved locale changes.
void setL10n(AppLocalizations l) {
  _current = l;
  Intl.defaultLocale = l.localeName;
}

AppLocalizations _forDevice() {
  final l = lookupAppLocalizations(resolveAppLocale(PlatformDispatcher.instance.locales));
  Intl.defaultLocale = l.localeName;
  return l;
}

/// Language code of the current strings ("pl", "en", "zh"...), for APIs
/// that take a language (geocoding, alerts).
String get appLanguage => l10n.localeName.split('_').first;

/// Picks the best supported locale for the device's preferred languages,
/// like Android picks string resources: exact region
/// first (en_GB, pt_PT, zh_TW…), then the language, then English.
Locale resolveAppLocale(List<Locale>? preferred) {
  const aliases = {'iw': 'he', 'in': 'id', 'tl': 'fil', 'no': 'nb', 'nn': 'nb'};
  final supported = AppLocalizations.supportedLocales;
  for (final p in preferred ?? const <Locale>[]) {
    final lang = aliases[p.languageCode] ?? p.languageCode;
    var country = p.countryCode;
    if (lang == 'zh' && country == null && p.scriptCode == 'Hant') country = 'TW';
    if (lang == 'zh' && country == 'MO') country = 'HK';
    if (lang == 'zh' && p.scriptCode == 'Hans') country = null;
    for (final s in supported) {
      if (s.languageCode == lang && s.countryCode != null && s.countryCode == country) return s;
    }
    for (final s in supported) {
      if (s.languageCode == lang && s.countryCode == null) return s;
    }
  }
  return const Locale('en');
}

/// Decimal separator of the current language ("," in Polish, "." in English).
String get decimalSeparator {
  try {
    return NumberFormat.decimalPattern(l10n.localeName).symbols.DECIMAL_SEP;
  } catch (_) {
    return '.';
  }
}
