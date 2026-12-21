import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// «هدفك الشهري» داخل البطاقة المتدرجة: زر التعديل، والتقدم وشريطه.
/// بلا هدف يظهر «لم تحدد هدفاً» دون شريط.
class MonthlyGoalProgress extends StatelessWidget {
  const MonthlyGoalProgress({
    super.key,
    required this.done,
    required this.goal,
    required this.gender,
    required this.onEdit,
  });

  final int done;
  final int? goal;
  final StudentGender gender;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = colors.onPrimary;
    final dim = onCard.withValues(alpha: 0.15);
    final ratio = goal == null ? 0.0 : (done / goal!).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: AppSpacing.sm,
              children: [
                Flexible(
                  child: Text(
                    l10n.achievementsGoalLabel,
                    style: text.labelLarge?.copyWith(color: onCard),
                  ),
                ),
                Tooltip(
                  message: l10n.achievementsGoalEdit,
                  child: Material(
                    color: dim,
                    shape: const CircleBorder(),
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: onEdit,
                      child: SizedBox.square(
                        dimension: AppSizes.iconButton,
                        child: Icon(
                          Icons.edit,
                          size: AppSizes.iconSm,
                          color: onCard,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              goal == null
                  ? l10n.achievementsGoalNone(gender.name)
                  : l10n.achievementsGoalProgress(
                      done,
                      goal!,
                      (ratio * 100).round(),
                    ),
              style: text.labelLarge?.copyWith(color: onCard),
            ),
          ],
        ),
        if (goal != null)
          ClipRRect(
            borderRadius: AppRadius.pillAll,
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: AppSizes.progressBar,
              color: context.extraColors.turquoiseBright,
              backgroundColor: dim,
            ),
          ),
      ],
    );
  }
}
