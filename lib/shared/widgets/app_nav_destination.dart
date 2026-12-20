import 'package:material_ui/material_ui.dart';

/// عنصر في شريط التنقل السفلي: اسمه وأيقونتاه (العادية والنشطة).
class AppNavDestination {
  const AppNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
