import 'package:equatable/equatable.dart';

/// A place the user follows. [id] is stable across sessions
/// (geocoding id for searched places, `current` for the device location).
class Place extends Equatable {
  const Place({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    this.admin1,
    this.admin2,
    this.admin3,
    this.countryCode,
    this.country,
    this.isCurrent = false,
  });

  static const currentId = 'current';

  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final String? admin1;
  final String? admin2;
  final String? admin3;
  final String? countryCode;
  final String? country;
  final bool isCurrent;

  /// "Kraków, Małopolskie, PL" — the format of the original search list.
  String get searchLabel {
    final parts = <String>[name];
    if (admin1 != null && admin1!.isNotEmpty && admin1 != name) {
      parts.add(admin1!);
    }
    if (countryCode != null && countryCode!.isNotEmpty) parts.add(countryCode!);
    return parts.join(', ');
  }

  Place copyWith({String? name, bool? isCurrent, double? latitude, double? longitude}) => Place(
        id: id,
        name: name ?? this.name,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
        admin1: admin1,
        admin2: admin2,
        admin3: admin3,
        countryCode: countryCode,
        country: country,
        isCurrent: isCurrent ?? this.isCurrent,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'lat': latitude,
        'lon': longitude,
        'admin1': admin1,
        'admin2': admin2,
        'admin3': admin3,
        'cc': countryCode,
        'country': country,
        'current': isCurrent,
      };

  factory Place.fromJson(Map<String, dynamic> j) => Place(
        id: j['id'] as String,
        name: j['name'] as String,
        latitude: (j['lat'] as num).toDouble(),
        longitude: (j['lon'] as num).toDouble(),
        admin1: j['admin1'] as String?,
        admin2: j['admin2'] as String?,
        admin3: j['admin3'] as String?,
        countryCode: j['cc'] as String?,
        country: j['country'] as String?,
        isCurrent: j['current'] as bool? ?? false,
      );

  @override
  List<Object?> get props => [id, name, latitude, longitude, isCurrent];
}
