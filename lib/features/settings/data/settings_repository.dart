import 'package:material_ui/material_ui.dart';

/// واجهة حفظ إعدادات التطبيق (الثيم واللغة).
abstract interface class SettingsRepository {
  ThemeMode loadThemeMode();
  Locale loadLocale();
  Future<void> saveThemeMode(ThemeMode mode);
  Future<void> saveLocale(Locale locale);
}
