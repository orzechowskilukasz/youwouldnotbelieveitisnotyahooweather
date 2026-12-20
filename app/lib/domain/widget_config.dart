import '../l10n/l10n.dart';

/// Kinds of Android home-screen widget (the native `kind` names).
enum WidgetKind {
  small('small'),
  bar('4x1'),
  large('4x2'),
  clock('clock');

  const WidgetKind(this.id);
  final String id;

  String get label => switch (this) {
        small => 'Pogoda 1×1',
        bar => 'Pogoda 4×1',
        large => 'Pogoda 4×2',
        clock => l10n.widgetClock,
      };

  static WidgetKind? parse(String? id) {
    for (final k in values) {
      if (k.id == id) return k;
    }
    return null;
  }

  /// The original's options per widget: the 1×1 had no photo, only
  /// "Pokaż tło"; min/max was a 4×2 option.
  bool get hasPhoto => this != small;
  bool get hasBackground => this == small;
  bool get hasHiLo => this == large;
}

/// One widget's settings, stored natively as `wc_<widgetId>`.
class WidgetConfig {
  const WidgetConfig({this.place, this.photo = true, this.background = true, this.hiLo = true});

  /// Place id, or null for "the first page of the app".
  final String? place;
  final bool photo, background, hiLo;

  WidgetConfig copyWith({String? Function()? place, bool? photo, bool? background, bool? hiLo}) => WidgetConfig(
        place: place == null ? this.place : place(),
        photo: photo ?? this.photo,
        background: background ?? this.background,
        hiLo: hiLo ?? this.hiLo,
      );

  Map<String, Object?> toMap() => {'place': place, 'photo': photo, 'background': background, 'hilo': hiLo};

  factory WidgetConfig.fromMap(Map<Object?, Object?>? m) {
    if (m == null) return const WidgetConfig();
    bool flag(String k) => m[k] is bool ? m[k]! as bool : true;
    final p = m['place'];
    return WidgetConfig(
      place: p is String && p.isNotEmpty ? p : null,
      photo: flag('photo'),
      background: flag('background'),
      hiLo: flag('hilo'),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is WidgetConfig &&
      other.place == place &&
      other.photo == photo &&
      other.background == background &&
      other.hiLo == hiLo;

  @override
  int get hashCode => Object.hash(place, photo, background, hiLo);
}
