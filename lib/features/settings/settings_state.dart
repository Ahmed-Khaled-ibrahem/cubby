import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../../core/feedback_style.dart';
import '../../cube_3d/cube_look.dart';

enum AppLanguage { system, en, ar }

enum TurnSpeed {
  slow(0.5),
  normal(1),
  fast(1.8);

  const TurnSpeed(this.factor);

  final double factor;
}

enum CubeViewMode { threeD, flat }

class SettingsState {
  const SettingsState({
    this.language = AppLanguage.system,
    this.themeMode = ThemeMode.system,
    this.look = CubeLook.glossy,
    this.turnSpeed = TurnSpeed.normal,
    this.haptics = true,
    this.sounds = true,
    this.viewMode = CubeViewMode.threeD,
  });

  /// Values that are missing or no longer exist fall back to their defaults.
  factory SettingsState.fromJson(Map<String, dynamic> json) {
    const defaults = SettingsState();
    T read<T extends Enum>(String key, List<T> values, T fallback) =>
        values.asNameMap()[json[key]] ?? fallback;
    return SettingsState(
      language: read('language', AppLanguage.values, defaults.language),
      themeMode: read('themeMode', ThemeMode.values, defaults.themeMode),
      look: read('look', CubeLook.values, defaults.look),
      turnSpeed: read('turnSpeed', TurnSpeed.values, defaults.turnSpeed),
      haptics: json['haptics'] as bool? ?? defaults.haptics,
      sounds: json['sounds'] as bool? ?? defaults.sounds,
      viewMode: read('viewMode', CubeViewMode.values, defaults.viewMode),
    );
  }

  final AppLanguage language;
  final ThemeMode themeMode;
  final CubeLook look;
  final TurnSpeed turnSpeed;
  final bool haptics;
  final bool sounds;

  /// How the cube is shown while solving.
  final CubeViewMode viewMode;

  FeedbackStyle get feedback => FeedbackStyle(haptics: haptics, sounds: sounds);

  SettingsState copyWith({
    AppLanguage? language,
    ThemeMode? themeMode,
    CubeLook? look,
    TurnSpeed? turnSpeed,
    bool? haptics,
    bool? sounds,
    CubeViewMode? viewMode,
  }) => SettingsState(
    language: language ?? this.language,
    themeMode: themeMode ?? this.themeMode,
    look: look ?? this.look,
    turnSpeed: turnSpeed ?? this.turnSpeed,
    haptics: haptics ?? this.haptics,
    sounds: sounds ?? this.sounds,
    viewMode: viewMode ?? this.viewMode,
  );

  Map<String, dynamic> toJson() => {
    'language': language.name,
    'themeMode': themeMode.name,
    'look': look.name,
    'turnSpeed': turnSpeed.name,
    'haptics': haptics,
    'sounds': sounds,
    'viewMode': viewMode.name,
  };
}
