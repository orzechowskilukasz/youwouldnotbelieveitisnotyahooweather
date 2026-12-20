import 'package:equatable/equatable.dart';

enum AlertSeverity { minor, moderate, severe, extreme, unknown }

/// An official weather warning for a place (MeteoAlarm in Europe,
/// National Weather Service in the USA).
class WeatherAlert extends Equatable {
  const WeatherAlert({
    required this.id,
    required this.event,
    required this.headline,
    required this.description,
    required this.severity,
    required this.source,
    this.instruction,
    this.onset,
    this.expires,
    this.sent,
    this.area,
  });

  final String id;
  final String event;
  final String headline;
  final String description;
  final String? instruction;
  final AlertSeverity severity;
  final DateTime? onset;
  final DateTime? expires;
  final DateTime? sent;
  final String? area;
  final String source;

  bool isActive(DateTime nowUtc) => expires == null || expires!.isAfter(nowUtc);

  @override
  List<Object?> get props => [id];
}
