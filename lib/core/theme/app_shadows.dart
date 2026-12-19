import 'package:material_ui/material_ui.dart';

/// ظلال التصميم (نفس قيم Tailwind المستخدمة في Figma، أسود بشفافية).
/// اللون يُمرَّر من الثيم (colorScheme.shadow) حتى لا نكتب لوناً في الودجت.
abstract final class AppShadows {
  /// shadow-sm: الأزرار.
  static List<BoxShadow> sm(Color shadow) => [
    BoxShadow(
      color: shadow.withValues(alpha: 0.05),
      offset: const Offset(0, 1),
      blurRadius: 2,
    ),
  ];

  /// shadow-md: البطاقات.
  static List<BoxShadow> md(Color shadow) => [
    BoxShadow(
      color: shadow.withValues(alpha: 0.1),
      offset: const Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -1,
    ),
    BoxShadow(
      color: shadow.withValues(alpha: 0.1),
      offset: const Offset(0, 2),
      blurRadius: 4,
      spreadRadius: -2,
    ),
  ];

  /// shadow-lg: شريط التنقل السفلي.
  static List<BoxShadow> lg(Color shadow) => [
    BoxShadow(
      color: shadow.withValues(alpha: 0.1),
      offset: const Offset(0, 10),
      blurRadius: 15,
      spreadRadius: -3,
    ),
    BoxShadow(
      color: shadow.withValues(alpha: 0.1),
      offset: const Offset(0, 4),
      blurRadius: 6,
      spreadRadius: -4,
    ),
  ];

  /// shadow-xl: شعار شاشة البداية.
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
