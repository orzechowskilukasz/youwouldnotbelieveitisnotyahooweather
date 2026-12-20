import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/location.dart';
import '../../domain/settings.dart';

/// Persists settings and the list of followed places.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _kUnit = 'unit';
  static const _kData = 'dataLimit';
  static const _kCurrent = 'useCurrentLocation';
  static const _kTenDays = 'tenDays';
  static const _kModules = 'moduleOrder';
  static const _kPlaces = 'places';
  static const _kLastCurrent = 'lastCurrentPlace';

  AppSettings load() {
    final order = _prefs.getStringList(_kModules);
    var modules = ModuleId.values.toList();
    if (order != null) {
      final parsed = [
        for (final n in order) ...ModuleId.values.where((m) => m.name == n),
      ];
      // Keep modules added in later versions.
      modules = [...parsed, ...ModuleId.values.where((m) => !parsed.contains(m))];
    }
    return AppSettings(
      unit: _prefs.getString(_kUnit) == 'f' ? TempUnit.fahrenheit : TempUnit.celsius,
      dataLimit: DataLimit.values.firstWhere(
        (d) => d.name == _prefs.getString(_kData),
        orElse: () => DataLimit.unlimited,
      ),
      useCurrentLocation: _prefs.getBool(_kCurrent) ?? true,
      tenDays: _prefs.getBool(_kTenDays) ?? true,
      moduleOrder: modules,
    );
  }

  Future<void> save(AppSettings s) async {
    await _prefs.setString(_kUnit, s.unit == TempUnit.fahrenheit ? 'f' : 'c');
    await _prefs.setString(_kData, s.dataLimit.name);
    await _prefs.setBool(_kCurrent, s.useCurrentLocation);
    await _prefs.setBool(_kTenDays, s.tenDays);
    await _prefs.setStringList(_kModules, [for (final m in s.moduleOrder) m.name]);
  }

  List<Place> loadPlaces() {
    final raw = _prefs.getString(_kPlaces);
    if (raw == null) return const [];
    try {
      return [for (final j in (jsonDecode(raw) as List).cast<Map<String, dynamic>>()) Place.fromJson(j)];
    } catch (_) {
      return const [];
    }
  }

  Future<void> savePlaces(List<Place> places) =>
      _prefs.setString(_kPlaces, jsonEncode([for (final p in places) p.toJson()]));

  Place? loadLastCurrentPlace() {
    final raw = _prefs.getString(_kLastCurrent);
    if (raw == null) return null;
    try {
      return Place.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveLastCurrentPlace(Place p) => _prefs.setString(_kLastCurrent, jsonEncode(p.toJson()));
}
