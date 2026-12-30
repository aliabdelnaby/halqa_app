import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import 'app_nav_destination.dart';

/// عنصر عادي في شريط التنقل: أيقونة فوق اسم، والنشط بالثانوي وأيقونة ممتلئة.
/// بلا أيقونة ([showIcon] = false) يبقى مكانها فارغاً تحت الدائرة الوسطى.
class AppNavBarItem extends StatelessWidget {
  const AppNavBarItem({
    super.key,
    required this.destination,
    required this.selected,
    required this.onTap,
    this.showIcon = true,
  });

  final AppNavDestination destination;
  final bool selected;
  final VoidCallback onTap;
  final bool showIcon;

  /// فوقه يظهر «99+».
  static const int maxBadge = 99;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = selected ? colors.secondary : colors.onSurfaceVariant;
    return Semantics(
      button: true,
      selected: selected,
      // قارئ الشاشة ينطق العدد مع الاسم.
      label: destination.badge > 0
          ? '${destination.label} (${destination.badge})'
          : destination.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.xs,
            children: [
              if (showIcon)
                Badge.count(
                  count: destination.badge,
                  maxCount: AppNavBarItem.maxBadge,
                  isLabelVisible: destination.badge > 0,
                  child: Icon(
                    selected ? destination.selectedIcon : destination.icon,
                    size: AppSizes.iconLg,
                    color: color,
                  ),
                )
              else
                const SizedBox.square(dimension: AppSizes.iconLg),
              Text(
                destination.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                // اسم النشط أثقل قليلاً حتى يتميّز بغير اللون وحده.
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color,
                  fontWeight: selected ? FontWeight.w700 : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
