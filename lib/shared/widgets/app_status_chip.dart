import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';

/// ألوان الوسم في التصميم.
enum AppChipTone { teal, purple, success, warning, error }

/// وسم صغير على شكل كبسولة (حالة، مهارة، عدد).
class AppStatusChip extends StatelessWidget {
  const AppStatusChip({super.key, required this.label, required this.tone});

  final String label;
  final AppChipTone tone;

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
    };
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.pillAll,
      ),
      child: Text(
        label,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: foreground),
      ),
    );
  }
}
