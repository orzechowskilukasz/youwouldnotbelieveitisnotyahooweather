import 'package:geolocator/geolocator.dart';

import '../../domain/location.dart';
import '../api/geocoding_api.dart';

/// Why "Bieżąca lokalizacja" works or not; drives the location banners
/// and the low-accuracy bar.
enum LocationStatus {
  /// Working (or not checked yet).
  ok,

  /// Location services are off ("Serwery lokalizacji są wyłączone").
  serviceOff,

  /// The app may not use the location.
  denied,

  /// Only the approximate location is allowed ("Mała dokładność lokalizacji").
  reduced,
}

/// Device location ("Bieżąca lokalizacja").
class LocationService {
  LocationService(this._geo);

  final GeocodingApi _geo;

  /// The place (null when unknown) and the state of location access.
  /// Asks for the permission the first time.
  /// With [ask] false the permission is only checked: closing the system
  /// dialog resumes the app, and asking again from there would loop.
  /// [onStatus] hears the status as soon as it is known, before the
  /// (possibly slow) position fix.
  Future<(Place?, LocationStatus)> locate({bool ask = true, void Function(LocationStatus)? onStatus}) async {
    if (!await Geolocator.isLocationServiceEnabled()) return (null, LocationStatus.serviceOff);
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied && ask) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied || perm == LocationPermission.deniedForever) {
      return (null, LocationStatus.denied);
    }
    var status = LocationStatus.ok;
    try {
      if (await Geolocator.getLocationAccuracy() == LocationAccuracyStatus.reduced) status = LocationStatus.reduced;
    } catch (_) {}
    onStatus?.call(status);
    Position? pos;
    try {
      pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.low, timeLimit: Duration(seconds: 15)),
      );
    } catch (_) {
      pos = await Geolocator.getLastKnownPosition();
    }
    if (pos == null) return (null, status);
    return (await _geo.reverse(pos.latitude, pos.longitude), status);
  }

  /// "Zezwól": asks again, or opens the app's settings once Android no
  /// longer shows the prompt. Also where precise location is granted.
  Future<void> requestPermission() async {
    final perm = await Geolocator.requestPermission();
    if (perm == LocationPermission.deniedForever || perm == LocationPermission.denied) {
      await Geolocator.openAppSettings();
    }
  }

  Future<void> openAppSettings() => Geolocator.openAppSettings();

  /// "Włącz lokalizację".
  Future<void> openLocationSettings() => Geolocator.openLocationSettings();
}
