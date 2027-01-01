import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// ألوان التصميم التي لا مكان لها في ColorScheme:
/// حالات النجاح والتحذير، الألوان الناعمة، وتدرّج الهوية.
@immutable
class AppExtraColors extends ThemeExtension<AppExtraColors> {
  const AppExtraColors({
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.turquoiseBright,
    required this.turquoiseSoft,
    required this.purpleSoft,
    required this.brandGradient,
    required this.onBrandGradient,
  });

  final Color success;
  final Color onSuccess;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color onWarning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color turquoiseBright;
  final Color turquoiseSoft;
  final Color purpleSoft;

  /// تدرّج البطاقات البارزة والزر الرئيسي: يبدأ بنفسجياً من جهة البداية
  /// (اليمين في العربية) وينتهي تركوازياً.
  final LinearGradient brandGradient;

  /// النص والأيقونات فوق تدرّج الهوية: أبيض في الوضعين، لأن التدرّج غامق
  /// فيهما بينما onPrimary في الداكن بنفسجي غامق.
  final Color onBrandGradient;

  static const AppExtraColors light = AppExtraColors(
    success: AppColors.success,
    onSuccess: AppColors.onSuccess,
    successContainer: AppColors.successContainer,
    onSuccessContainer: AppColors.onSuccessContainer,
    warning: AppColors.warning,
    onWarning: AppColors.onWarning,
    warningContainer: AppColors.warningContainer,
    onWarningContainer: AppColors.onWarningContainer,
    turquoiseBright: AppColors.turquoiseBright,
    turquoiseSoft: AppColors.turquoiseSoft,
    purpleSoft: AppColors.purpleSoft,
    brandGradient: LinearGradient(
      begin: AlignmentDirectional.centerStart,
      end: AlignmentDirectional.centerEnd,
      colors: [AppColors.purpleDeep, AppColors.teal],
    ),
    onBrandGradient: AppColors.onPrimary,
  );

  static const AppExtraColors dark = AppExtraColors(
    success: AppDarkColors.success,
    onSuccess: AppDarkColors.onSuccess,
    successContainer: AppDarkColors.successContainer,
    onSuccessContainer: AppDarkColors.onSuccessContainer,
    warning: AppDarkColors.warning,
    onWarning: AppDarkColors.onWarning,
    warningContainer: AppDarkColors.warningContainer,
    onWarningContainer: AppDarkColors.onWarningContainer,
    turquoiseBright: AppDarkColors.turquoiseBright,
    turquoiseSoft: AppDarkColors.turquoiseSoft,
    purpleSoft: AppDarkColors.purpleSoft,
    brandGradient: LinearGradient(
      begin: AlignmentDirectional.centerStart,
      end: AlignmentDirectional.centerEnd,
      colors: [AppColors.purpleDeep, AppColors.teal],
    ),
    onBrandGradient: AppColors.onPrimary,
  );

  @override
  AppExtraColors copyWith({
    Color? success,
    Color? onSuccess,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? turquoiseBright,
    Color? turquoiseSoft,
    Color? purpleSoft,
    LinearGradient? brandGradient,
    Color? onBrandGradient,
  }) {
    return AppExtraColors(
      success: success ?? this.success,
      onSuccess: onSuccess ?? this.onSuccess,
      successContainer: successContainer ?? this.successContainer,
      onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      onWarningContainer: onWarningContainer ?? this.onWarningContainer,
      turquoiseBright: turquoiseBright ?? this.turquoiseBright,
      turquoiseSoft: turquoiseSoft ?? this.turquoiseSoft,
      purpleSoft: purpleSoft ?? this.purpleSoft,
      brandGradient: brandGradient ?? this.brandGradient,
      onBrandGradient: onBrandGradient ?? this.onBrandGradient,
    );
  }

  @override
  AppExtraColors lerp(AppExtraColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppExtraColors(
      success: c(success, other.success),
      onSuccess: c(onSuccess, other.onSuccess),
      successContainer: c(successContainer, other.successContainer),
      onSuccessContainer: c(onSuccessContainer, other.onSuccessContainer),
      warning: c(warning, other.warning),
      onWarning: c(onWarning, other.onWarning),
      warningContainer: c(warningContainer, other.warningContainer),
      onWarningContainer: c(onWarningContainer, other.onWarningContainer),
      turquoiseBright: c(turquoiseBright, other.turquoiseBright),
      turquoiseSoft: c(turquoiseSoft, other.turquoiseSoft),
      purpleSoft: c(purpleSoft, other.purpleSoft),
      brandGradient: LinearGradient.lerp(
        brandGradient,
        other.brandGradient,
        t,
      )!,
      onBrandGradient: c(onBrandGradient, other.onBrandGradient),
    );
  }
}

/// اختصار: context.extraColors.success
extension AppExtraColorsX on BuildContext {
  AppExtraColors get extraColors => Theme.of(this).extension<AppExtraColors>()!;
}
