import 'dart:async';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pogoda/l10n/l10n.dart';

/// Tests run in Polish (the app's main language) on a 24-hour device.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  binding.platformDispatcher.alwaysUse24HourFormatTestValue = true;
  await initializeDateFormatting();
  setL10n(lookupAppLocalizations(const Locale('pl')));
  await testMain();
}
