import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:material_ui/material_ui.dart' show ThemeMode;

import '../../cube_3d/cube_look.dart';
import 'settings_state.dart';

/// The user's preferences, saved on the phone.
class SettingsCubit extends HydratedCubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void setLanguage(AppLanguage value) => emit(state.copyWith(language: value));

  void setThemeMode(ThemeMode value) => emit(state.copyWith(themeMode: value));

  void setLook(CubeLook value) => emit(state.copyWith(look: value));

  void setTurnSpeed(TurnSpeed value) => emit(state.copyWith(turnSpeed: value));

  void setHaptics(bool value) => emit(state.copyWith(haptics: value));

  void setSounds(bool value) => emit(state.copyWith(sounds: value));

  void setViewMode(CubeViewMode value) => emit(state.copyWith(viewMode: value));

  @override
  SettingsState fromJson(Map<String, dynamic> json) =>
      SettingsState.fromJson(json);

  @override
  Map<String, dynamic> toJson(SettingsState state) => state.toJson();
}
