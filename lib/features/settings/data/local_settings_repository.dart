import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'settings_repository.dart';

/// تنفيذ محلي عبر shared_preferences. الإعدادات خاصة بالجهاز
/// فلا حاجة لنسخة Supabase.
class LocalSettingsRepository implements SettingsRepository {
  /// [deviceLanguage] لغة الجهاز لأول فتح، وتُمرَّر في الاختبارات.
  LocalSettingsRepository(this._prefs, {String? deviceLanguage})
    : _deviceLanguage =
          deviceLanguage ??
          WidgetsBinding.instance.platformDispatcher.locale.languageCode;

  final SharedPreferences _prefs;
  final String _deviceLanguage;

  static const _themeKey = 'theme_mode';
  static const _localeKey = 'locale';

  /// العربية هي الافتراضية حسب متطلبات المشروع.
  static const _defaultLanguage = 'ar';
  static const _supported = ['ar', 'en'];

  @override
  ThemeMode loadThemeMode() {
    final saved = _prefs.getString(_themeKey);
    return ThemeMode.values.firstWhere(
      (m) => m.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  /// المحفوظة إن اختارها الطالب، وإلا لغة الجهاز أول مرة إن كانت عربية أو
  /// إنجليزية، وإلا العربية.
  @override
  Locale loadLocale() => Locale(
    _prefs.getString(_localeKey) ??
        (_supported.contains(_deviceLanguage)
            ? _deviceLanguage
            : _defaultLanguage),
  );

  @override
  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeKey, mode.name);

  @override
  Future<void> saveLocale(Locale locale) =>
      _prefs.setString(_localeKey, locale.languageCode);
}
