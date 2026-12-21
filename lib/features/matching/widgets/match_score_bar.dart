import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// عامل في تحليل النسبة: اسمه ووزنه، ونصيبه من الوزن، وشريط بطوله.
class MatchScoreBar extends StatelessWidget {
  const MatchScoreBar({
    super.key,
    required this.label,
    required this.value,
    required this.max,
    required this.color,
    this.note,
  });

  final String label;
  final int value;
  final int max;
  final Color color;

  /// شرح تحت الشريط (مثل سبب الصفر في التبادل المتبادل).
  final String? note;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final valueColor = value == 0 ? colors.onSurfaceVariant : color;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                label,
                style: text.bodyMedium?.copyWith(color: colors.onSurface),
              ),
            ),
            // الأرقام من اليسار لليمين حتى تُقرأ «48 / 50» في اللغتين.
            Text(
              context.l10n.matchDetailsFactorValue(value, max),
              textDirection: TextDirection.ltr,
              style: text.titleSmall?.copyWith(color: valueColor),
            ),
          ],
        ),
        LinearProgressIndicator(
          value: value / max,
          minHeight: AppSizes.progressBar,
          color: color,
          backgroundColor: context.extraColors.purpleSoft,
          borderRadius: AppRadius.pillAll,
        ),
        if (note case final note?)
          Text(
            note,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
      ],
    );
  }
}
