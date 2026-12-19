/// المسافات من Figma (gap وpadding). استخدمها بدل الأرقام المباشرة.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;

  /// هامش الصفحة الأفقي.
  static const double pageMargin = 20;

  /// مسافة أسفل المحتوى حتى لا يختفي تحت شريط التنقل السفلي.
  static const double navClearance = 112;
}
