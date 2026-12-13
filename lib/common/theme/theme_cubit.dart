import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/common/settings/settings_storage.dart';

/// Cubit управления темой оформления (светлая/тёмная).
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._settings) : super(_settings.themeMode);

  final SettingsStorage _settings;

  void toggleTheme() {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    emit(next);
    _settings.setThemeMode(next);
  }

  void setThemeMode(ThemeMode mode) {
    emit(mode);
    _settings.setThemeMode(mode);
  }
}
