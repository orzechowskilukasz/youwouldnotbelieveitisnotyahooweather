import 'package:equatable/equatable.dart';
import '../l10n/l10n.dart';

enum TempUnit { celsius, fahrenheit }

/// "Limity dla sieci komórkowych" options of the original settings.
enum DataLimit {
  wifiOnly,
  mb1,
  mb5,
  mb10,
  unlimited;

  String get label => switch (this) {
        wifiOnly => l10n.dataWifiOnly,
        mb1 => l10n.dataPerDay(1),
        mb5 => l10n.dataPerDay(5),
        mb10 => l10n.dataPerDay(10),
        unlimited => l10n.dataUnlimited,
      };
}

/// Reorderable modules below the forecast (order mirrors the original).
enum ModuleId { windPressure, precipitation, details, map, sunMoon }

class AppSettings extends Equatable {
  const AppSettings({
    this.unit = TempUnit.celsius,
    this.dataLimit = DataLimit.unlimited,
    this.useCurrentLocation = true,
    this.tenDays = true,
    this.moduleOrder = ModuleId.values,
  });

  final TempUnit unit;
  final DataLimit dataLimit;
  final bool useCurrentLocation;
  final bool tenDays;
  final List<ModuleId> moduleOrder;

  AppSettings copyWith({
    TempUnit? unit,
    DataLimit? dataLimit,
    bool? useCurrentLocation,
    bool? tenDays,
    List<ModuleId>? moduleOrder,
  }) =>
      AppSettings(
        unit: unit ?? this.unit,
        dataLimit: dataLimit ?? this.dataLimit,
        useCurrentLocation: useCurrentLocation ?? this.useCurrentLocation,
        tenDays: tenDays ?? this.tenDays,
        moduleOrder: moduleOrder ?? this.moduleOrder,
      );

  @override
  List<Object?> get props => [unit, dataLimit, useCurrentLocation, tenDays, moduleOrder];
}
