import 'package:material_ui/material_ui.dart';

import 'app_typography.dart';

/// أنماط نصوص من Figma لا مكان لها في TextTheme القياسي.
/// بلا لون عمداً: اللون يُضاف عند الاستخدام من colorScheme.
abstract final class AppTextStyles {
  static const String _cairo = AppTypography.headingFont;
  static const String _ibm = AppTypography.bodyFont;

  /// نصوص الصفحات القانونية: IBM 12/19.5.
  static const TextStyle legalBody = TextStyle(
    fontFamily: _ibm,
    fontSize: 12 * AppTypography.scale,
    height: 19.5 / 12,
    fontWeight: FontWeight.w400,
  );

  /// وصف صغير بخط عريض: IBM Bold 12/18.
  static const TextStyle bodySmallStrong = TextStyle(
    fontFamily: _ibm,
    fontSize: 12 * AppTypography.scale,
    height: 18 / 12,
    fontWeight: FontWeight.w700,
  );

  /// شارات وروابط صغيرة بخط Cairo: SemiBold 12/16.
  static const TextStyle labelCairo = TextStyle(
    fontFamily: _cairo,
    fontSize: 12 * AppTypography.scale,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
  );

  /// كلمة «حلقة» في الـ header: Cairo Bold 18/18.
  static const TextStyle brandWordmark = TextStyle(
    fontFamily: _cairo,
    fontSize: 18 * AppTypography.scale,
    height: 1,
    fontWeight: FontWeight.w700,
  );

  /// عنوان الـ header السياقي: Cairo Bold 20/25.
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: _cairo,
    fontSize: 20 * AppTypography.scale,
    height: 25 / 20,
    fontWeight: FontWeight.w700,
  );

  /// الاسم اللاتيني تحت الشعار: IBM SemiBold 16/24 مع letterSpacing 0.4.
  static const TextStyle brandSubtitle = TextStyle(
    fontFamily: _ibm,
    fontSize: 16 * AppTypography.scale,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
  );

  // الأرقام: Figma يستخدم Source Code Pro، ونستبدله بـ IBM Plex بأرقام
  // متساوية العرض (tabular) حتى لا نضيف خطاً ثالثاً للأرقام فقط.

  /// أرقام صغيرة (عدّادات، أكواد): 12/16.
  static const TextStyle monoSmall = TextStyle(
    fontFamily: _ibm,
    fontSize: 12 * AppTypography.scale,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
  );

  /// خانات رمز التحقق OTP: 18.
  static const TextStyle monoOtp = TextStyle(
    fontFamily: _ibm,
    fontSize: 18 * AppTypography.scale,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
  );
}
