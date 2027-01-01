import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';

/// بطاقة «بانتظار مراجعتك» بتدرّج الهوية: العدد الكلي وتفصيله وزر «مراجعة
/// الآن»، أو «لا شيء ينتظر مراجعتك» بلا زر.
class AdminWaitingCard extends StatelessWidget {
  const AdminWaitingCard({
    super.key,
    required this.reports,
    required this.support,
    required this.skills,
    required this.onReview,
  });

  final int reports;
  final int support;

  /// مهارات مكتوبة بـ«أخرى» لم تُراجع.
  final int skills;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    final total = reports + support + skills;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Text(
                      l10n.adminHomeWaitingTitle,
                      style: text.titleMedium?.copyWith(color: onCard),
                    ),
                    if (total > 0) ...[
                      Text(
                        '$total',
                        style: text.displaySmall?.copyWith(
                          color: onCard,
                          fontFeatures: AppTextStyles.monoSmall.fontFeatures,
                        ),
                      ),
                      Text(
                        '${l10n.adminReportOpenCount(reports)} • '
                        '${l10n.adminWaitingSupport(support)} • '
                        '${l10n.adminWaitingSkills(skills)}',
                        style: text.bodyMedium?.copyWith(
                          color: onCard.withValues(alpha: 0.9),
                        ),
                      ),
                    ] else
                      Text(
                        l10n.adminHomeNothingWaiting,
                        style: text.bodyMedium?.copyWith(
                          color: onCard.withValues(alpha: 0.9),
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                width: AppSizes.messageIconBox,
                height: AppSizes.messageIconBox,
                decoration: BoxDecoration(
                  // دائرة بيضاء شفافة فوق التدرّج.
                  color: onCard.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  total > 0 ? Icons.pending_actions : Icons.task_alt,
                  size: AppSizes.iconLg,
                  color: onCard,
                ),
              ),
            ],
          ),
          if (total > 0)
            FilledButton(
              onPressed: onReview,
              style: FilledButton.styleFrom(
                backgroundColor: colors.surfaceContainerLowest,
                foregroundColor: colors.primary,
              ),
              child: Text(l10n.adminHomeReviewNow, textAlign: TextAlign.center),
            ),
        ],
      ),
    );
  }
}
