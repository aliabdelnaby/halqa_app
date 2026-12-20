import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// زر التصفية بجانب البحث: بنصّه في تبويب الطلاب، وأيقونة فقط في المهارات.
class ExploreFilterButton extends StatelessWidget {
  const ExploreFilterButton({
    super.key,
    required this.showLabel,
    required this.onPressed,
  });

  final bool showLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final label = context.l10n.exploreFilter;
    final icon = Icon(Icons.tune, size: AppSizes.iconMd, color: colors.primary);
    return Tooltip(
      message: label,
      child: Material(
        color: context.extraColors.purpleSoft,
        shape: RoundedRectangleBorder(
          borderRadius: showLabel ? AppRadius.pillAll : AppRadius.buttonAll,
          side: BorderSide(color: colors.surfaceContainerHigh),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSizes.inputHeight,
              minWidth: AppSizes.inputHeight,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: showLabel ? AppSpacing.lg : AppSpacing.sm,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: AppSpacing.sm,
                children: [
                  icon,
                  if (showLabel)
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.primary),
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
