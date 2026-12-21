import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// سطر مادة في لوحة الاختيار. المختارة تركوازية بعلامة صح.
class SkillSubjectTile extends StatelessWidget {
  const SkillSubjectTile({
    super.key,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? context.extraColors.turquoiseSoft
            : colors.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.buttonAll,
          side: selected
              ? BorderSide(color: colors.secondary)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
            child: Padding(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.xl,
                vertical: AppSpacing.md,
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: colors.onSurface),
                    ),
                  ),
                  if (selected)
                    Icon(
                      Icons.check_circle,
                      size: AppSizes.iconMd,
                      color: colors.secondary,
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
