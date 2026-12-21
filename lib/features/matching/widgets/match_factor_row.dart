import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// عامل من عوامل النسبة: اسمه ووزنه، وشريط بطول الوزن، وسؤال يشرحه.
class MatchFactorRow extends StatelessWidget {
  const MatchFactorRow({
    super.key,
    required this.title,
    required this.hint,
    required this.weight,
    required this.color,
  });

  final String title;
  final String hint;
  final int weight;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                title,
                style: text.titleSmall?.copyWith(color: colors.onSurface),
              ),
            ),
            Text(
              context.l10n.matchScore(weight),
              style: text.titleSmall?.copyWith(color: color),
            ),
          ],
        ),
        LinearProgressIndicator(
          value: weight / 100,
          minHeight: AppSizes.progressBar,
          color: color,
          backgroundColor: context.extraColors.purpleSoft,
          borderRadius: AppRadius.pillAll,
        ),
        Text(
          hint,
          style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
