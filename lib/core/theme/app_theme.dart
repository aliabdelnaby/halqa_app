import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// ثيمات التطبيق (فاتح وداكن).
abstract final class AppTheme {
  static const String _headingFont = 'Cairo';
  static const String _bodyFont = 'IBMPlexSansArabic';

  static ThemeData light() => _build(
        const ColorScheme.light(
          primary: AppColors.teal,
          secondary: AppColors.turquoise,
          tertiary: AppColors.violet,
        ),
      );

  // TODO(dark): بانتظار اعتماد الألوان
  static ThemeData dark() => _build(
        const ColorScheme.dark(
          primary: AppColors.teal,
          secondary: AppColors.turquoise,
          tertiary: AppColors.violet,
        ),
      );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(colorScheme: scheme, fontFamily: _bodyFont);
    return base.copyWith(textTheme: _withHeadingFont(base.textTheme));
  }

  /// العناوين بخط Cairo، وبقية النصوص تبقى بخط IBM Plex.
  static TextTheme _withHeadingFont(TextTheme t) {
    TextStyle? h(TextStyle? s) => s?.copyWith(fontFamily: _headingFont);
    return t.copyWith(
      displayLarge: h(t.displayLarge),
      displayMedium: h(t.displayMedium),
      displaySmall: h(t.displaySmall),
      headlineLarge: h(t.headlineLarge),
      headlineMedium: h(t.headlineMedium),
      headlineSmall: h(t.headlineSmall),
      titleLarge: h(t.titleLarge),
      titleMedium: h(t.titleMedium),
      titleSmall: h(t.titleSmall),
    );
  }
}
