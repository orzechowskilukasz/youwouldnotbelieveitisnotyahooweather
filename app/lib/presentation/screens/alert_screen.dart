import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/alert.dart';
import '../../domain/location.dart';
import '../style.dart';
import 'util_scaffold.dart';
import '../../l10n/l10n.dart';

class AlertScreen extends StatelessWidget {
  const AlertScreen({super.key, required this.alerts, required this.place});
  final List<WeatherAlert> alerts;
  final Place place;

  static final _fmt = DateFormat('EEE d MMM, HH:mm', 'pl');

  static Color severityColor(AlertSeverity s) => switch (s) {
        AlertSeverity.extreme => const Color(0xFFD0021B),
        AlertSeverity.severe => const Color(0xFFF5A623),
        AlertSeverity.moderate => const Color(0xFFF8E71C),
        _ => const Color(0xFF9B9B9B),
      };

  @override
  Widget build(BuildContext context) {
    return UtilScaffold(
      title: l10n.alertsTitle(place.name),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        separatorBuilder: (_, _) => const Divider(color: Color(0xFF3A3A3B), height: 32),
        itemBuilder: (_, i) {
          final a = alerts[i];
          String? t(DateTime? d) => d == null ? null : _fmt.format(d.toLocal());
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: severityColor(a.severity), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                Expanded(child: Text(a.event, style: S.lg(w: FontWeight.w600))),
              ]),
              const SizedBox(height: 6),
              if (a.onset != null || a.expires != null)
                Text('${t(a.onset) ?? ''} – ${t(a.expires) ?? ''}', style: S.md(color: const Color(0xFFBBBBBB))),
              if (a.area != null) Text(a.area!, style: S.md(color: const Color(0xFFBBBBBB))),
              const SizedBox(height: 10),
              if (a.headline.isNotEmpty && a.headline != a.event) Text(a.headline, style: S.md(w: FontWeight.w600).copyWith(fontSize: 15)),
              const SizedBox(height: 6),
              Text(a.description, style: S.md().copyWith(fontSize: 15, height: 1.4)),
              if (a.instruction != null && a.instruction!.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(a.instruction!, style: S.md().copyWith(fontSize: 15, height: 1.4)),
              ],
              const SizedBox(height: 10),
              Text(l10n.alertSource(a.source), style: S.md(color: const Color(0xFF8A8A8A)).copyWith(fontSize: 12)),
            ],
          );
        },
      ),
    );
  }
}
