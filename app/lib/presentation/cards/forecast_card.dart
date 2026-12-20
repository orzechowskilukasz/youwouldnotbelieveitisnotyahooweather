import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/units.dart';
import '../../domain/weather.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/lines.dart';
import '../widgets/weather_icon.dart';
import '../../l10n/l10n.dart';

/// "Prognoza": hourly strip, 5/10 daily rows and the "5 dni | 10 dni" switch.
class ForecastCard extends ConsumerWidget {
  const ForecastCard({super.key, required this.forecast});

  final Forecast forecast;

  /// Precipitation chance is shown next to icons from this value up.
  static const pcpThreshold = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final u = ref.watch(unitsProvider);
    final tenDays = ref.watch(settingsProvider.select((s) => s.tenDays));
    final now = forecast.localNow();
    final next = DateTime(now.year, now.month, now.day, now.hour).add(const Duration(hours: 1));
    final hours = forecast.upcomingHours(count: 24, now: next);
    final days = forecast.daily.take(tenDays ? 10 : 5).toList();

    return Container(
      margin: const EdgeInsets.fromLTRB(S.sideMargin, 0, S.sideMargin, S.moduleGap),
      decoration: BoxDecoration(color: S.moduleBg, borderRadius: BorderRadius.circular(2)),
      padding: const EdgeInsets.fromLTRB(S.padSm, S.padSm, S.padSm, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.forecast, style: S.lg(), semanticsLabel: l10n.forecastHeading),
          const SolidLine(),
          SizedBox(
            height: S.hourlyH + 6,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: hours.length,
              itemBuilder: (_, i) => _HourlyItem(hours[i], u),
            ),
          ),
          const SizedBox(height: S.padSm),
          const DottedLine(),
          for (final d in days) ...[
            _DailyRow(d, u),
            const DottedLine(),
          ],
          _FiveTen(
            tenDays: tenDays,
            onChanged: (v) => ref.read(settingsProvider.notifier).update((s) => s.copyWith(tenDays: v)),
          ),
        ],
      ),
    );
  }
}

class _HourlyItem extends StatelessWidget {
  const _HourlyItem(this.h, this.u);
  final HourlyPoint h;
  final Units u;

  @override
  Widget build(BuildContext context) {
    final p = h.precipitationProbability;
    return Semantics(
      label: '${hhmm(h.time)}, ${h.condition.description(isDay: h.isDay)}, ${u.deg(h.temperature)}',
      excludeSemantics: true,
      child: SizedBox(
        width: S.hourlyW + 10,
        child: Column(
          children: [
            const SizedBox(height: 4),
            Text(hourLabel(h.time), style: S.md()),
            SizedBox(
              height: S.hourlyIcon + 6,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  WeatherIcon(kind: h.condition.icon, isDay: h.isDay, size: S.hourlyIcon),
                  if (p != null && p >= ForecastCard.pcpThreshold && h.condition.isPrecipitation)
                    // Icon is centred in this 35 dp box: top 3 dp.
                    _Pop(p, iconLeft: 0, iconTop: (S.hourlyIcon + 6 - S.hourlyIcon) / 2, iconSize: S.hourlyIcon),
                ],
              ),
            ),
            Text(u.deg(h.temperature), style: S.md()),
          ],
        ),
      ),
    );
  }
}

/// Chance of precipitation at the icon's top-right: from 5 dp inside the
/// icon's right edge, baseline 8 dp below the icon's top, small text, a
/// little dimmed.
class _Pop extends StatelessWidget {
  const _Pop(this.p, {required this.iconLeft, required this.iconTop, required this.iconSize});
  final int p;
  final double iconLeft, iconTop, iconSize;

  static const size = 10.0;
  static const ascent = 0.95; // Figtree ascender, in em

  @override
  Widget build(BuildContext context) => Positioned(
        left: iconLeft + iconSize - 5,
        top: iconTop + 8 - size * ascent,
        child: Text('$p',
            textHeightBehavior: const TextHeightBehavior(applyHeightToFirstAscent: false),
            style: S.md(color: const Color(0xB3FFFFFF)).copyWith(fontSize: size, height: 1)),
      );
}

class _DailyRow extends StatelessWidget {
  const _DailyRow(this.d, this.u);
  final DailyPoint d;
  final Units u;

  @override
  Widget build(BuildContext context) {
    final p = d.precipitationProbability;
    final showPcp = p != null && p >= ForecastCard.pcpThreshold && (d.condition.isPrecipitation || p >= 30);
    return Semantics(
      label: showPcp
          ? l10n.dailyLabelPop(weekdayName(d.date), d.condition.description(isDay: true), u.deg(d.max), u.deg(d.min), p)
          : l10n.dailyLabel(weekdayName(d.date), d.condition.description(isDay: true), u.deg(d.max), u.deg(d.min)),
      excludeSemantics: true,
      child: SizedBox(
        height: S.dailyH,
        child: LayoutBuilder(builder: (context, c) {
          final w = c.maxWidth;
          return Stack(
            children: [
              Align(alignment: Alignment.centerLeft, child: Text(weekdayName(d.date), style: S.lg())),
              Positioned(
                left: w * 0.5 - 20,
                top: 0,
                bottom: 0,
                child: SizedBox(
                  width: 50,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.centerLeft,
                    children: [
                      Positioned(left: 0, top: 8, child: WeatherIcon(kind: d.condition.icon, size: 30)),
                      if (showPcp) _Pop(p, iconLeft: 0, iconTop: 8, iconSize: 30),
                    ],
                  ),
                ),
              ),
              Positioned(
                right: w * 0.17,
                top: 0,
                bottom: 0,
                child: Center(child: Text(u.deg(d.max), style: S.lg())),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                child: Center(child: Text(u.deg(d.min), style: S.lg(color: S.lowBlue))),
              ),
            ],
          );
        }),
      ),
    );
  }
}

class _FiveTen extends StatelessWidget {
  const _FiveTen({required this.tenDays, required this.onChanged});
  final bool tenDays;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget item(String label, bool active, bool value) => InkWell(
          onTap: () => onChanged(value),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(label, style: S.md(color: active ? Colors.white : S.forecastGray).copyWith(fontSize: 14)),
          ),
        );
    return SizedBox(
      height: 42,
      child: Row(
        children: [
          item(l10n.fiveDays, !tenDays, false),
          const SizedBox(width: 18),
          Container(width: 1, height: 15, color: S.forecastGray),
          const SizedBox(width: 18),
          item(l10n.tenDays, tenDays, true),
        ],
      ),
    );
  }
}
