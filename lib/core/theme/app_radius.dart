import 'package:material_ui/material_ui.dart';

/// زوايا العناصر من Figma.
abstract final class AppRadius {
  /// toggle وcheckbox.
  static const double control = 10;

  /// حقول الإدخال.
  static const double input = 12;

  /// الأزرار والتبويبات.
  static const double button = 16;

  /// البطاقات والبانرات وصندوق الشعار.
  static const double card = 24;

  /// chips وavatars والأزرار الدائرية.
  static const double pill = 999;

  static const BorderRadius inputAll = BorderRadius.all(Radius.circular(input));
  static const BorderRadius buttonAll = BorderRadius.all(
    Radius.circular(button),
  );
  static const BorderRadius cardAll = BorderRadius.all(Radius.circular(card));
  static const BorderRadius pillAll = BorderRadius.all(Radius.circular(pill));
}
