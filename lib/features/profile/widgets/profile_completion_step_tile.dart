import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// صف خطوة في «خطوات إكمال الملف»: علامة الاكتمال، والعنوان وشرحه، وسهم
/// للخطوة الناقصة التي يُضغط عليها لإكمالها.
class ProfileCompletionStepTile extends StatelessWidget {
  const ProfileCompletionStepTile({
    super.key,
    required this.title,
    required this.done,
    this.subtitle,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final bool done;

  /// للخطوات الناقصة فقط.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Semantics(
      checked: done,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              Icon(
                done ? Icons.check_circle : Icons.radio_button_unchecked,
                size: AppSizes.iconLg,
                color: done
                    ? context.extraColors.success
                    : colors.outlineVariant,
              ),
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
                    if (subtitle case final line?)
                      Text(
                        line,
                        style: text.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(
                  Icons.chevron_right,
                  size: AppSizes.iconLg,
                  color: colors.onSurfaceVariant,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
