import 'dart:math';

import '../l10n/l10n.dart';

/// Moon phase as a fraction of the synodic month (0 = new, 0.5 = full).
double moonAge(DateTime utc) {
  // Reference new moon: 2000-01-06 18:14 UTC.
  final ref = DateTime.utc(2000, 1, 6, 18, 14);
  const synodic = 29.530588853;
  final days = utc.difference(ref).inSeconds / 86400.0;
  final age = days % synodic;
  return (age < 0 ? age + synodic : age) / synodic;
}

/// Index 0..7 matching [moonPhaseNames].
int moonPhaseIndex(DateTime utc) => ((moonAge(utc) * 8) + 0.5).floor() % 8;

List<String> get moonPhaseNames => [
      l10n.moonPhase0,
      l10n.moonPhase1,
      l10n.moonPhase2,
      l10n.moonPhase3,
      l10n.moonPhase4,
      l10n.moonPhase5,
      l10n.moonPhase6,
      l10n.moonPhase7,
    ];

/// Illuminated fraction 0..1.
double moonIllumination(DateTime utc) => (1 - cos(2 * pi * moonAge(utc))) / 2;
