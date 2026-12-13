import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minecraft_mod_list/common/settings/settings_storage.dart';

/// Cubit управления языком интерфейса (ru/en).
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings) : super(_settings.locale);

  final SettingsStorage _settings;

  void toggleLocale() {
    final next = state.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(next);
    _settings.setLocale(next);
  }

  void setLocale(Locale locale) {
    emit(locale);
    _settings.setLocale(locale);
  }
}
