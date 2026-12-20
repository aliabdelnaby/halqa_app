import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// صف قائمة قابل للضغط: أيقونة، وعنوان ووصف اختياري، وسهم في النهاية.
/// أبيض بحدود (بطاقة مستقلة)، أو بنفسجي فاتح بلا حدود (داخل بطاقة).
class AppMenuTile extends StatelessWidget {
  const AppMenuTile({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.iconColor,
    this.iconBoxColor,
    this.borderColor,
    this.soft = false,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  /// الافتراضي الأساسي (البنفسجي).
  final Color? iconColor;

  /// إن وُجد تظهر الأيقونة داخل مربع بهذا اللون، وإلا تظهر وحدها.
  final Color? iconBoxColor;

  /// حدود مميزة لصف يحتاج انتباه الطالب.
  final Color? borderColor;
  final bool soft;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final accent = iconColor ?? colors.primary;
    final iconWidget = Icon(icon, size: AppSizes.iconMd, color: accent);
    final shape = RoundedRectangleBorder(
      borderRadius: AppRadius.cardAll,
      side: soft
          ? BorderSide.none
          : BorderSide(color: borderColor ?? colors.surfaceContainerHigh),
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardAll,
        boxShadow: soft ? null : AppShadows.sm(colors.shadow),
      ),
      child: Material(
        color: soft
            ? context.extraColors.purpleSoft
            : colors.surfaceContainerLowest,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                if (iconBoxColor case final box?)
                  Container(
                    width: AppSizes.menuIconBox,
                    height: AppSizes.menuIconBox,
                    decoration: BoxDecoration(
                      color: box,
                      borderRadius: AppRadius.buttonAll,
                    ),
                    child: iconWidget,
                  )
                else
                  iconWidget,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.xs,
                    children: [
                      Text(
                        title,
                        style: text.titleMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      if (subtitle case final hint?)
                        Text(
                          hint,
                          style: text.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
                // arrow_forward ينعكس تلقائياً فيشير لليسار في العربية.
                Icon(
                  Icons.arrow_forward,
                  size: AppSizes.iconMd,
                  color: colors.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
