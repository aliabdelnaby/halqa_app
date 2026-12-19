import 'package:material_ui/material_ui.dart';

/// ظلال التصميم (نفس قيم Tailwind المستخدمة في Figma).
/// اللون يُمرَّر من الثيم (colorScheme.shadow) حتى لا نكتب لوناً في الودجت.
abstract final class AppShadows {
  /// shadow-xl: ظل كبير ناعم، مستخدم تحت شعار شاشة البداية.
  static List<BoxShadow> xl(Color shadow) => [
        BoxShadow(
          color: shadow.withValues(alpha: 0.1),
          offset: const Offset(0, 20),
          blurRadius: 25,
          spreadRadius: -5,
        ),
        BoxShadow(
          color: shadow.withValues(alpha: 0.1),
          offset: const Offset(0, 8),
          blurRadius: 10,
          spreadRadius: -6,
        ),
      ];
}
