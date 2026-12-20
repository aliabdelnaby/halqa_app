import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// كبسولة اختيار مهارة: ممتلئة بالبنفسجي أو التركوازي عند الاختيار،
/// وبنفسجية فاتحة بحدود عند عدمه.
class SkillChoiceChip extends StatelessWidget {
  const SkillChoiceChip({
    super.key,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.teal = false,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  /// مهارات التعلم تُملأ بالتركوازي، ومهارات التعليم بالبنفسجي.
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selectedColor = teal ? colors.secondary : colors.primary;
    final foreground = isSelected ? colors.onPrimary : colors.onSurface;
    return Semantics(
      selected: isSelected,
      button: true,
      child: Material(
        color: isSelected ? selectedColor : context.extraColors.purpleSoft,
        shape: StadiumBorder(
          side: BorderSide(
            color: isSelected ? selectedColor : colors.surfaceContainerHigh,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.pillAll,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.buttonHeight),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: AppSpacing.sm,
                children: [
                  Icon(icon, size: AppSizes.iconMd, color: foreground),
                  Flexible(
                    child: Text(
                      label,
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(color: foreground),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
