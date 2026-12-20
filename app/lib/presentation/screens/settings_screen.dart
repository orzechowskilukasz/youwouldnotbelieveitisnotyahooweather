import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/settings.dart';
import '../providers/providers.dart';
import '../style.dart';
import 'util_scaffold.dart';
import 'widget_config_screen.dart';
import '../../l10n/l10n.dart';

const appVersion = '1.0.0';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);
    return UtilScaffold(
      title: l10n.settings,
      body: ListView(
        children: [
          UtilRow(
            child: Row(
              children: [
                Expanded(child: Text(l10n.tempUnit, style: S.lg())),
                UnitToggle(
                  value: s.unit,
                  onChanged: (u) => notifier.update((x) => x.copyWith(unit: u)),
                ),
              ],
            ),
          ),
          UtilRow(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const DataLimitScreen())),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.cellularLimits, style: S.lg()),
                Text(s.dataLimit.label, style: S.md(color: const Color(0xFFAAAAAA)).copyWith(fontSize: 10)),
              ],
            ),
          ),
          if (Platform.isAndroid)
            UtilRow(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WidgetListScreen())),
              child: Text(l10n.widgetSettings, style: S.lg()),
            ),
          UtilRow(
            child: Row(
              children: [
                Expanded(child: Text(l10n.version, style: S.lg())),
                Text(appVersion, style: S.md()),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              l10n.credits,
              style: S.md(color: const Color(0xFF9A9A9A)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Text(
              'Hallucinated by Lukasz Orzechowski',
              style: S.md(color: const Color(0xFF9A9A9A)),
            ),
          ),
        ],
      ),
    );
  }
}

/// The °F / °C segmented toggle (selected half in blue).
class UnitToggle extends StatelessWidget {
  const UnitToggle({super.key, required this.value, required this.onChanged});
  final TempUnit value;
  final ValueChanged<TempUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget seg(String label, TempUnit u, BorderRadius r) => Semantics(
          button: true,
          selected: value == u,
          child: GestureDetector(
            onTap: () => onChanged(u),
            child: Container(
              width: 54,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: value == u ? S.toggleBlue : const Color(0xFF6B6B6B), borderRadius: r),
              child: Text(label, style: S.md().copyWith(fontSize: 14)),
            ),
          ),
        );
    return Row(mainAxisSize: MainAxisSize.min, children: [
      seg('°F', TempUnit.fahrenheit, const BorderRadius.horizontal(left: Radius.circular(2))),
      seg('°C', TempUnit.celsius, const BorderRadius.horizontal(right: Radius.circular(2))),
    ]);
  }
}

class DataLimitScreen extends ConsumerWidget {
  const DataLimitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cur = ref.watch(settingsProvider.select((s) => s.dataLimit));
    return UtilScaffold(
      title: l10n.cellularLimits,
      body: RadioGroup<DataLimit>(
        groupValue: cur,
        onChanged: (v) {
          if (v != null) ref.read(settingsProvider.notifier).update((s) => s.copyWith(dataLimit: v));
        },
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.cellularLimitsInfo,
                  style: S.md(color: const Color(0xFFAAAAAA))),
            ),
            for (final d in DataLimit.values)
              RadioListTile<DataLimit>(
                value: d,
                activeColor: S.toggleBlue,
                title: Text(d.label, style: S.md().copyWith(fontSize: 16)),
              ),
          ],
        ),
      ),
    );
  }
}
