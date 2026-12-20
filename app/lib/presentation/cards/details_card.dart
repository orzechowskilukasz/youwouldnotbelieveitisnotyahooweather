import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/summary.dart';
import '../../core/units.dart';
import '../../domain/weather.dart';
import '../providers/providers.dart';
import '../style.dart';
import '../widgets/lines.dart';
import '../widgets/module_card.dart';
import '../widgets/weather_icon.dart';
import '../../l10n/l10n.dart';

/// "Szczegóły": big icon, feels-like (Odczuwalna), humidity, visibility, UV, air quality
/// and the day / night description.
class DetailsCard extends ConsumerWidget {
  const DetailsCard({super.key, required this.forecast});
  final Forecast forecast;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final u = ref.watch(unitsProvider);
    final c = forecast.current;
    final uv = c.uvIndex ?? forecast.today.uvIndexMax ?? 0;
    final aqi = forecast.europeanAqi;

    Widget row(String label, Widget value, {String? sem}) => Semantics(
          label: sem,
          excludeSemantics: sem != null,
          child: SizedBox(
            height: 46,
            child: Row(
              children: [
                Expanded(child: Text(label, style: S.md().copyWith(fontSize: 14))),
                value,
              ],
            ),
          ),
        );

    final rows = <Widget>[
      row(l10n.feelsLike, Text(u.deg(c.apparentTemperature), style: S.lg()), sem: '${l10n.feelsLike} ${u.deg(c.apparentTemperature)}'),
      row(l10n.humidity, Text('${c.humidity}%', style: S.lg())),
      row(l10n.visibility, Text(u.distance(c.visibilityKm), style: S.lg())),
      row(
        l10n.uvIndex,
        Row(children: [
          Text(uvDescription(uv), style: S.md().copyWith(fontSize: 14)),
          const SizedBox(width: 10),
          Text('${uv.round()}', style: S.lg()),
        ]),
      ),
      if (aqi != null)
        row(
          l10n.airQuality,
          Row(children: [
            Text(aqiDescription(aqi), style: S.md().copyWith(fontSize: 14)),
            const SizedBox(width: 10),
            Text('$aqi', style: S.lg()),
          ]),
        ),
    ];

    return ModuleCard(
      title: l10n.details,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 120,
                child: Center(
                  child: WeatherIcon(kind: c.condition.icon, isDay: c.isDay, size: 96),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  children: [
                    for (var i = 0; i < rows.length; i++) ...[
                      rows[i],
                      if (i < rows.length - 1) const DottedLine(),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const DottedLine(),
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 5),
            child: Text(todaySummary(forecast, u), style: S.md().copyWith(fontSize: 14, height: 1.4)),
          ),
        ],
      ),
    );
  }
}
