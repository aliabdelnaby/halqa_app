import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// سطر في ملخص التبادل: من يعلّم من، والمهارة بخط كبير ملوّن.
class ExchangeSummaryRow extends StatelessWidget {
  const ExchangeSummaryRow({
    super.key,
    required this.icon,
    required this.label,
    required this.skill,
    required this.background,
    required this.accent,
  });

  final IconData icon;
  final String label;
  final String skill;
  final Color background;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: background,
        borderRadius: AppRadius.buttonAll,
      ),
      // يلتفّ اسم المهارة تحت العبارة في الشاشات الضيقة أو الخط الكبير.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.md,
        runSpacing: AppSpacing.xs,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.sm,
            children: [
              Icon(icon, size: AppSizes.iconMd, color: accent),
              Flexible(
                child: Text(
                  label,
                  style: text.bodyMedium?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          Text(skill, style: text.headlineMedium?.copyWith(color: accent)),
        ],
      ),
    );
  }
}
