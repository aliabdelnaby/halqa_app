import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_repository.dart';

/// تنفيذ محلي عبر shared_preferences. الإعدادات خاصة بالجهاز
/// فلا حاجة لنسخة Supabase.
class LocalSettingsRepository implements SettingsRepository {
  LocalSettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _themeKey = 'theme_mode';
  static const _localeKey = 'locale';

  /// العربية هي الافتراضية حسب متطلبات المشروع.
  static const _defaultLanguage = 'ar';

  @override
  ThemeMode loadThemeMode() {
    final saved = _prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (m) => m.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  @override
  Locale loadLocale() =>
      Locale(_prefs.getString(_localeKey) ?? _defaultLanguage);

  @override
  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode.name);

  @override
  Future<void> saveLocale(Locale locale) =>
      _prefs.setString(_localeKey, locale.languageCode);
}
