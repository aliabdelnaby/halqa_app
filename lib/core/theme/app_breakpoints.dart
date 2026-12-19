import 'package:material_ui/material_ui.dart';

import 'app_spacing.dart';

/// فئات عرض الشاشة حسب Material 3 (Window size classes).
enum WindowSize { compact, medium, expanded }

/// حدود التجاوب. التصميم في Figma للهاتف فقط (390)، فالتابلت يعرض نفس
/// التخطيط في المنتصف بعرض أقصى بدل أن يتمدد على الشاشة كلها.
abstract final class AppBreakpoints {
  /// من هنا يبدأ التابلت الصغير والهاتف بالعرض.
  static const double medium = 600;

  /// من هنا يبدأ التابلت الكبير.
  static const double expanded = 840;

  /// أقصى عرض للشاشات الضيقة (ترحيب، دخول، نماذج، تفاصيل).
  static const double narrowContent = 520;

  /// أقصى عرض للشاشات الواسعة (قوائم وشبكات بطاقات).
  static const double wideContent = 960;

  /// أقصى تكبير لخط النظام: نحترم إعداد المستخدم حتى هذا الحد
  /// حتى لا ينكسر التخطيط مع التكبير الشديد.
  static const double maxTextScale = 1.3;
}

/// اختصارات التجاوب: context.windowSize وcontext.pageMargin.
extension ResponsiveX on BuildContext {
  WindowSize get windowSize {
    // sizeOf لا يعيد البناء إلا عند تغيّر المقاس، لا مع كل تغيّر في MediaQuery.
    final width = MediaQuery.sizeOf(this).width;
    if (width >= AppBreakpoints.expanded) return WindowSize.expanded;
    if (width >= AppBreakpoints.medium) return WindowSize.medium;
    return WindowSize.compact;
  }

  bool get isCompact => windowSize == WindowSize.compact;

  /// هامش الصفحة الأفقي، يكبر مع الشاشة.
  double get pageMargin => switch (windowSize) {
    WindowSize.compact => AppSpacing.pageMargin,
    WindowSize.medium => AppSpacing.pageMarginMedium,
    WindowSize.expanded => AppSpacing.pageMarginExpanded,
  };
}
