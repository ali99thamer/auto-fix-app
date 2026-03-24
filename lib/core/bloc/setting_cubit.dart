import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';

part 'setting_state.dart';

class SettingsCubit extends HydratedCubit<SettingsState> {
  SettingsCubit()
    : super(
        SettingsState(themeMode: ThemeMode.system, locale: const Locale('en')),
      );

  // تغيير الثيم
  void toggleTheme(bool isDark) {
    emit(
      SettingsState(
        themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
        locale: state.locale,
      ),
    );
  }

  // تغيير اللغة
  void changeLanguage(String langCode) {
    emit(SettingsState(themeMode: state.themeMode, locale: Locale(langCode)));
  }

  // حفظ البيانات تلقائياً
  @override
  SettingsState? fromJson(Map<String, dynamic> json) {
    return SettingsState(
      themeMode: ThemeMode.values[json['themeMode']],
      locale: Locale(json['langCode']),
    );
  }

  @override
  Map<String, dynamic>? toJson(SettingsState state) {
    return {
      'themeMode': state.themeMode.index,
      'langCode': state.locale.languageCode,
    };
  }
}
