import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../data/settings_repository.dart';
import 'settings_state.dart';

/// يدير اختيار الثيم واللغة ويحفظهما.
class SettingsCubit extends Cubit<SettingsState> {
  // القراءة متزامنة عند الإنشاء حتى لا يومض التطبيق بإعدادات خاطئة.
  SettingsCubit(this._repository)
      : super(
          SettingsState(
            themeMode: _repository.loadThemeMode(),
            locale: _repository.loadLocale(),
          ),
        );

  final SettingsRepository _repository;

  Future<void> setThemeMode(ThemeMode mode) async {
    emit(state.copyWith(themeMode: mode));
    await _repository.saveThemeMode(mode);
  }

  /// يقلب بين الفاتح والداكن. نمرّر السطوع الظاهر حالياً
  /// لأن وضع «النظام» لا يحدد وحده أيهما معروض.
  Future<void> toggleTheme(Brightness current) => setThemeMode(
        current == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
      );

  Future<void> setLocale(Locale locale) async {
    emit(state.copyWith(locale: locale));
    await _repository.saveLocale(locale);
  }

  Future<void> toggleLanguage() => setLocale(
        Locale(state.locale.languageCode == 'ar' ? 'en' : 'ar'),
      );
}
