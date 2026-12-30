import 'package:material_ui/material_ui.dart';

/// عنصر في شريط التنقل السفلي: اسمه وأيقونتاه (العادية والنشطة).
/// [badge] عدّاد أحمر فوق الأيقونة، ويختفي عند الصفر.
class AppNavDestination {
  const AppNavDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.badge = 0,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final int badge;
}
