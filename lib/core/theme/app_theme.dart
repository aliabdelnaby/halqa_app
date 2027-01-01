import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_extra_colors.dart';
import 'app_radius.dart';
import 'app_sizes.dart';
import 'app_typography.dart';

/// ثيمات التطبيق (فاتح وداكن).
abstract final class AppTheme {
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

  static ThemeData dark() => _build(
    const ColorScheme.dark(
      primary: AppDarkColors.primary,
      onPrimary: AppDarkColors.onPrimary,
      primaryContainer: AppDarkColors.primaryContainer,
      onPrimaryContainer: AppDarkColors.onPrimaryContainer,
      secondary: AppDarkColors.secondary,
      onSecondary: AppDarkColors.onSecondary,
      secondaryContainer: AppDarkColors.secondaryContainer,
      onSecondaryContainer: AppDarkColors.onSecondaryContainer,
      tertiary: AppDarkColors.tertiary,
      onTertiary: AppDarkColors.onTertiary,
      tertiaryContainer: AppDarkColors.tertiaryContainer,
      onTertiaryContainer: AppDarkColors.onTertiaryContainer,
      error: AppDarkColors.error,
      onError: AppDarkColors.onError,
      errorContainer: AppDarkColors.errorContainer,
      onErrorContainer: AppDarkColors.onErrorContainer,
      surface: AppDarkColors.surface,
      onSurface: AppDarkColors.onSurface,
      onSurfaceVariant: AppDarkColors.onSurfaceVariant,
      surfaceDim: AppDarkColors.surfaceDim,
      surfaceBright: AppDarkColors.surfaceBright,
      surfaceContainerLowest: AppDarkColors.surfaceContainerLowest,
      surfaceContainerLow: AppDarkColors.surfaceContainerLow,
      surfaceContainer: AppDarkColors.surfaceContainer,
      surfaceContainerHigh: AppDarkColors.surfaceContainerHigh,
      surfaceContainerHighest: AppDarkColors.surfaceContainerHighest,
      outline: AppDarkColors.outline,
      outlineVariant: AppDarkColors.outlineVariant,
      inverseSurface: AppDarkColors.inverseSurface,
      onInverseSurface: AppDarkColors.onInverseSurface,
      inversePrimary: AppDarkColors.inversePrimary,
      shadow: AppColors.shadow,
      scrim: AppColors.scrim,
      // نلغي صبغة الأسطح المرفوعة حتى تبقى البطاقات بلونها في الباليت.
      surfaceTint: Colors.transparent,
    ),
    AppExtraColors.dark,
  );

  static ThemeData _build(ColorScheme scheme, AppExtraColors extra) {
    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: AppTypography.bodyFont,
      extensions: [extra],
    );
    final text = AppTypography.apply(base.textTheme);
    // مقاسات الأزرار والحقول والبطاقات من Figma، حتى لا تكررها كل شاشة.
    final buttonStyle = ButtonStyle(
      minimumSize: const WidgetStatePropertyAll(Size(0, AppSizes.buttonHeight)),
      shape: const WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: AppRadius.buttonAll),
      ),
      textStyle: WidgetStatePropertyAll(text.labelLarge),
    );
    OutlineInputBorder inputBorder(Color color) => OutlineInputBorder(
      borderRadius: AppRadius.inputAll,
      borderSide: BorderSide(color: color),
    );
    return base.copyWith(
      textTheme: text,
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(style: buttonStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surfaceContainerLowest,
        hintStyle: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        border: inputBorder(scheme.outlineVariant),
        enabledBorder: inputBorder(scheme.outlineVariant),
        focusedBorder: inputBorder(scheme.primary),
        errorBorder: inputBorder(scheme.error),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          // حدود البطاقات = surfaceContainerHigh (رمادي محايد بدل ‎#E7E0EF‎ في Figma).
          side: BorderSide(color: scheme.surfaceContainerHigh),
        ),
      ),
    );
  }
}
