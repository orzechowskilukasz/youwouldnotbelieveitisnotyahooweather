import 'dart:math';

/// A measured weather report from a nearby station (airport METAR).
/// The classic app showed observed "now" values rather than model output;
/// this is how we get the same.
class Observation {
  const Observation({
    required this.station,
    required this.timeUtc,
    required this.distanceKm,
    required this.temperature,
    this.dewpoint,
    this.windKmh,
    this.windDirection,
    this.pressure,
    this.visibilityKm,
    this.elevation,
  });

  final String station;
  final DateTime timeUtc;
  final double distanceKm;
  final double temperature;
  final double? dewpoint;
  final double? windKmh;
  final int? windDirection; // null when variable
  final double? pressure;
  final double? visibilityKm;
  final double? elevation; // station height above sea level, m

  /// Relative humidity from temperature and dewpoint (Magnus formula).
  int? get humidity {
    final d = dewpoint;
    if (d == null) return null;
    double es(double t) => exp(17.625 * t / (243.04 + t));
    return (100 * es(d) / es(temperature)).round().clamp(1, 100);
  }

  /// Largest height difference between station and place we accept:
  /// at the usual 6.5 °C/km lapse rate that is at most ~1.6 °C off.
  /// Without it Kasprowy Wierch (1987 m) got Poprad airport's (693 m)
  /// valley temperature.
  static const maxElevationDiff = 250.0;

  /// Representative of a place at [placeElevation] m (unknown → yes).
  bool suitsElevation(double? placeElevation) =>
      placeElevation == null || elevation == null || (elevation! - placeElevation).abs() <= maxElevationDiff;

  /// Usable for "now" if not older than [maxAge].
  bool isRecent(DateTime nowUtc, {Duration maxAge = const Duration(minutes: 90)}) =>
      nowUtc.difference(timeUtc) <= maxAge;

  Map<String, dynamic> toJson() => {
        'station': station,
        'time': timeUtc.toIso8601String(),
        'dist': distanceKm,
        'temp': temperature,
        'dewp': dewpoint,
        'wind': windKmh,
        'wdir': windDirection,
        'pres': pressure,
        'vis': visibilityKm,
        'elev': elevation,
      };

  factory Observation.fromJson(Map<String, dynamic> j) => Observation(
        station: j['station'] as String,
        timeUtc: DateTime.parse(j['time'] as String),
        distanceKm: (j['dist'] as num).toDouble(),
        temperature: (j['temp'] as num).toDouble(),
        dewpoint: (j['dewp'] as num?)?.toDouble(),
        windKmh: (j['wind'] as num?)?.toDouble(),
        windDirection: (j['wdir'] as num?)?.toInt(),
        elevation: (j['elev'] as num?)?.toDouble(),
        pressure: (j['pres'] as num?)?.toDouble(),
        visibilityKm: (j['vis'] as num?)?.toDouble(),
      );
}
