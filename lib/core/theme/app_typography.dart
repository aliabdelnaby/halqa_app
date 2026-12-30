import 'package:material_ui/material_ui.dart';

/// سُلّم الخطوط من نظام التصميم (Halqa V2.0).
/// Cairo للعناوين، وIBM Plex Sans Arabic للنصوص والتسميات.
abstract final class AppTypography {
  static const String headingFont = 'Cairo';
  static const String bodyFont = 'IBMPlexSansArabic';

  /// نسبة تصغير واحدة لكل مقاسات Figma بقرار (30-12-2026) لأن النصوص بدت
  /// كبيرة على الهاتف. تُطبَّق هنا وفي [AppTextStyles] فتبقى النسب بين
  /// المقاسات كما هي، وتكبير خط النظام يعمل فوقها كالمعتاد.
  static const double scale = 0.92;

  /// يطبّق المقاسات على TextTheme جاهز، فتبقى الألوان القادمة من ColorScheme.
  /// الأنماط التي لا يحددها التصميم (displaySmall، headlineSmall)
  /// تبقى بمقاسات Material مع تغيير الخط والتصغير بـ [scale].
  static TextTheme apply(TextTheme t) {
    return t.copyWith(
      // Figma يستخدم 36/45 (الـ md يقول 44)، والشاشات هي المرجع.
      displayLarge: _h(t.displayLarge, 36, 45, FontWeight.w800),
      // display-lg-mobile
      displayMedium: _h(t.displayMedium, 28, 36, FontWeight.w800),
      displaySmall: _material(t.displaySmall),
      headlineLarge: _h(t.headlineLarge, 24, 32, FontWeight.w700),
      headlineMedium: _h(t.headlineMedium, 20, 28, FontWeight.w700),
      headlineSmall: _material(t.headlineSmall),
      titleLarge: _h(t.titleLarge, 18, 26, FontWeight.w700),
      titleMedium: _h(t.titleMedium, 16, 24, FontWeight.w600),
      // غير موجود في md لكنه مستخدم في Figma (24 مرة).
      titleSmall: _h(t.titleSmall, 14, 20, FontWeight.w600),
      bodyLarge: _b(t.bodyLarge, 16, 24, FontWeight.w400),
      bodyMedium: _b(t.bodyMedium, 14, 22, FontWeight.w400),
      bodySmall: _b(t.bodySmall, 12, 18, FontWeight.w400),
      labelLarge: _b(t.labelLarge, 14, 20, FontWeight.w600),
      labelMedium: _b(t.labelMedium, 12, 16, FontWeight.w600),
      labelSmall: _b(t.labelSmall, 12, 16, FontWeight.w600),
    );
  }

  /// نمط Material بخط العناوين، مصغّراً بالنسبة نفسها.
  static TextStyle? _material(TextStyle? s) => s?.copyWith(
    fontFamily: headingFont,
    fontSize: s.fontSize == null ? null : s.fontSize! * scale,
  );

  static TextStyle? _h(TextStyle? s, double size, double line, FontWeight w) =>
      _style(s, headingFont, size, line, w);

  static TextStyle? _b(TextStyle? s, double size, double line, FontWeight w) =>
      _style(s, bodyFont, size, line, w);

  // ارتفاع السطر في Flutter نسبة من حجم الخط، لذا نقسم القيمة القادمة بالبكسل.
  static TextStyle? _style(
    TextStyle? s,
    String family,
    double size,
    double line,
    FontWeight weight,
  ) => s?.copyWith(
    fontFamily: family,
    fontSize: size * scale,
    height: line / size,
    fontWeight: weight,
    letterSpacing: 0,
  );
}
