import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// ألوان الوسم في التصميم.
enum AppChipTone { teal, purple, success, warning, error, outline }

/// وسم صغير على شكل كبسولة (حالة، مهارة، عدد).
class AppStatusChip extends StatelessWidget {
  const AppStatusChip({
    super.key,
    required this.label,
    required this.tone,
    this.icon,
  });

  final String label;
  final AppChipTone tone;

  /// أيقونة صغيرة اختيارية قبل النص (مثل درع التوافق).
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (background, foreground) = switch (tone) {
      AppChipTone.teal => (extra.turquoiseSoft, colors.secondary),
      AppChipTone.purple => (extra.purpleSoft, colors.primary),
      AppChipTone.success => (extra.successContainer, extra.success),
      AppChipTone.warning => (extra.warningContainer, extra.onWarningContainer),
      AppChipTone.error => (colors.errorContainer, colors.onErrorContainer),
      // أبيض بحدود فاتحة (مثل مهارات «يمكنه تعليمك»).
      AppChipTone.outline => (colors.surfaceContainerLowest, colors.onSurface),
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillAll,
        border: tone == AppChipTone.outline
            ? Border.all(color: colors.surfaceContainerHigh)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.xs,
        children: [
          if (icon != null)
            Icon(icon, size: AppSizes.iconSm, color: foreground),
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}
