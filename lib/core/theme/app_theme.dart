import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_extra_colors.dart';

/// ثيمات التطبيق (فاتح وداكن).
abstract final class AppTheme {
  static const String _headingFont = 'Cairo';
  static const String _bodyFont = 'IBMPlexSansArabic';

  static ThemeData light() => _build(
        const ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          primaryContainer: AppColors.primaryContainer,
          onPrimaryContainer: AppColors.onPrimaryContainer,
          secondary: AppColors.secondary,
          onSecondary: AppColors.onSecondary,
          secondaryContainer: AppColors.secondaryContainer,
          onSecondaryContainer: AppColors.onSecondaryContainer,
          tertiary: AppColors.tertiary,
          onTertiary: AppColors.onTertiary,
          tertiaryContainer: AppColors.tertiaryContainer,
          onTertiaryContainer: AppColors.onTertiaryContainer,
          error: AppColors.error,
          onError: AppColors.onError,
          errorContainer: AppColors.errorContainer,
          onErrorContainer: AppColors.onErrorContainer,
          surface: AppColors.surface,
          onSurface: AppColors.onSurface,
          onSurfaceVariant: AppColors.onSurfaceVariant,
          surfaceDim: AppColors.surfaceDim,
          surfaceBright: AppColors.surfaceBright,
          surfaceContainerLowest: AppColors.surfaceContainerLowest,
          surfaceContainerLow: AppColors.surfaceContainerLow,
          surfaceContainer: AppColors.surfaceContainer,
          surfaceContainerHigh: AppColors.surfaceContainerHigh,
          surfaceContainerHighest: AppColors.surfaceContainerHighest,
          outline: AppColors.outline,
          outlineVariant: AppColors.outlineVariant,
          inverseSurface: AppColors.inverseSurface,
          onInverseSurface: AppColors.onInverseSurface,
          inversePrimary: AppColors.inversePrimary,
          shadow: AppColors.shadow,
          scrim: AppColors.scrim,
          // نلغي صبغة الأسطح المرفوعة حتى تبقى البطاقات بيضاء كما في التصميم.
          surfaceTint: Colors.transparent,
        ),
        AppExtraColors.light,
      );

  // TODO(dark): بانتظار اعتماد الألوان. نظام التصميم لا يحوي ألواناً داكنة،
  // وقيم الأسطح هنا مؤقتة.
  static ThemeData dark() => _build(
        const ColorScheme.dark(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          tertiary: AppColors.tertiary,
          error: AppColors.error,
          surface: Color(0xFF121B1A),
          onSurface: Color(0xFFE4EFED),
          onPrimary: Color(0xFFFFFFFF),
          onSecondary: Color(0xFFFFFFFF),
          onTertiary: Color(0xFFFFFFFF),
        ),
        AppExtraColors.light,
      );

  static ThemeData _build(ColorScheme scheme, AppExtraColors extra) {
    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: _bodyFont,
      extensions: [extra],
    );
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
