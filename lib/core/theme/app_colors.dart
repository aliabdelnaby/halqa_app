import 'package:material_ui/material_ui.dart';

/// ألوان المشروع المعتمدة من نظام التصميم (Halqa V2.0، الوضع الفاتح).
/// هذا الملف هو المصدر الوحيد للقيم، والودجتس تقرأ من Theme ولا تستورده.
abstract final class AppColors {
  // الهوية
  static const Color purpleDeep = Color(0xFF3B1E78);
  // اللافندر الفاتح أبرد من قيمة Figma (‎#F6EDFF‎) حتى لا يميل للوردي على
  // شاشات الجوال (قرار 10 في DESIGN_INVENTORY).
  static const Color purpleSoft = Color(0xFFEFEEFB);
  static const Color teal = Color(0xFF006A68);
  static const Color turquoiseBright = Color(0xFF0FB5B3);
  static const Color turquoiseSoft = Color(0xFFE6FAF9);

  // الأساسي: الشاشات تستخدم purpleDeep للأزرار والروابط، لا #250060 الوارد
  // في ملف التصميم، فاعتمدنا ما يظهر فعلاً.
  static const Color primary = purpleDeep;
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = purpleDeep;
  static const Color onPrimaryContainer = Color(0xFFFFFFFF);

  static const Color secondary = teal;
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFF8BF0ED);
  static const Color onSecondaryContainer = Color(0xFF003736);

  static const Color tertiary = Color(0xFF002221);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFDDE1FF);
  static const Color onTertiaryContainer = Color(0xFF250060);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // الأسطح والنصوص
  static const Color surface = Color(0xFFF8F9FF);
  static const Color onSurface = Color(0xFF0B1C30);
  // الرماديات محايدة بلا صبغة (قرار 9 في DESIGN_INVENTORY): قيم Figma
  // مشتقة من البنفسجي فتظهر وردية، فاستُبدلت بدرجات بنفس الغمق تقريباً.
  static const Color onSurfaceVariant = Color(0xFF4A4A4A); // Figma #494551
  static const Color surfaceDim = Color(0xFFCBDBF5);
  static const Color surfaceBright = Color(0xFFFFFFFF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = purpleSoft;
  static const Color surfaceContainer = Color(0xFFE3E0F8); // Figma #E9DDFF
  static const Color surfaceContainerHigh = Color(0xFFE5E5E5); // Figma #E7E0EF
  // Figma #D0BCFF
  static const Color surfaceContainerHighest = Color(0xFFCCC6F0);
  static const Color outline = Color(0xFF757575); // Figma #7A7582
  static const Color outlineVariant = Color(0xFFC8C8C8); // Figma #CBC4D3
  static const Color inverseSurface = Color(0xFF213145);
  static const Color onInverseSurface = Color(0xFFEAF1FF);
  static const Color inversePrimary = Color(0xFFD0BCFF);
  static const Color shadow = Color(0xFF000000);
  static const Color scrim = Color(0xFF000000);

  // حالات (خارج ColorScheme، تُقرأ عبر AppExtraColors)
  static const Color success = Color(0xFF006C49);
  static const Color onSuccess = Color(0xFFFFFFFF);
  static const Color successContainer = Color(0xFFBEFFDB);
  static const Color onSuccessContainer = Color(0xFF002113);
  static const Color warning = Color(0xFF855300);
  static const Color onWarning = Color(0xFFFFFFFF);
  static const Color warningContainer = Color(0xFFFFEEDE);
  static const Color onWarningContainer = Color(0xFF2A1700);
}
