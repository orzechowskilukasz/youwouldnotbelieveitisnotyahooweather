import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/background_refresh.dart';
import 'l10n/l10n.dart';
import 'presentation/providers/providers.dart';
import 'presentation/screens/main_screen.dart';
import 'presentation/screens/widget_config_screen.dart';
import 'presentation/style.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
  // Hourly refresh while the app is closed (best effort; never blocks start-up).
  unawaited(registerBackgroundRefresh().catchError((Object _) {}));
  runApp(ProviderScope(
    overrides: [sharedPrefsProvider.overrideWithValue(prefs)],
    child: const PogodaApp(),
  ));
}

/// Entry point of the launcher's widget settings (WidgetConfigActivity).
@pragma('vm:entry-point')
Future<void> widgetConfigMain() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  final prefs = await SharedPreferences.getInstance();
  final args = await WidgetConfigBridge.launchArgs();
  if (args == null) {
    await WidgetConfigBridge.finish();
    return;
  }
  runApp(ProviderScope(
    overrides: [
      sharedPrefsProvider.overrideWithValue(prefs),
      // No location lookup here: the stored pages are enough.
      pagesProvider.overrideWith((ref) => ref.watch(widgetPlacesProvider)),
    ],
    child: MaterialApp(
      onGenerateTitle: (_) => l10n.widgetSettings,
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) => resolveAppLocale(locales),
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      theme: pogodaTheme(),
      builder: (context, child) => _Localized(child: child!),
      home: WidgetConfigScreen(widgetId: args.id, kind: args.kind, isNew: args.isNew, fromLauncher: true),
    ),
  ));
}

ThemeData pogodaTheme() => ThemeData(
      brightness: Brightness.dark,
      fontFamily: S.font,
      colorScheme: ColorScheme.fromSeed(seedColor: S.toggleBlue, brightness: Brightness.dark),
    );

class PogodaApp extends StatelessWidget {
  const PogodaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pogoda',
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) => resolveAppLocale(locales),
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      theme: pogodaTheme(),
      home: const MainScreen(),
      builder: (context, child) => _Localized(child: _LaunchFade(child: child!)),
    );
  }
}

/// Makes the resolved strings available as [l10n] (also outside widgets)
/// and rebuilds everything below when the device language changes.
class _Localized extends StatelessWidget {
  const _Localized({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    setL10n(l);
    return KeyedSubtree(key: ValueKey(l.localeName), child: child);
  }
}

/// Continues the native launch screen (plain sky blue) and fades it out
/// over 600 ms once the app has drawn its first frame.
class _LaunchFade extends StatefulWidget {
  const _LaunchFade({required this.child});
  final Widget child;

  @override
  State<_LaunchFade> createState() => _LaunchFadeState();
}

class _LaunchFadeState extends State<_LaunchFade> {
  bool _gone = false, _done = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _gone = true);
    });
  }

  @override
  Widget build(BuildContext context) => Stack(
        fit: StackFit.expand,
        children: [
          widget.child,
          if (!_done)
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: _gone ? 0 : 1,
                duration: const Duration(milliseconds: 600),
                onEnd: () => setState(() => _done = true),
                child: const ColoredBox(color: Color(0xFF29A3D9)),
              ),
            ),
        ],
      );
}
