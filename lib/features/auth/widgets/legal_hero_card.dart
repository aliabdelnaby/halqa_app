import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/legal_document.dart';
import 'legal_document_text.dart';

/// رأس الوثيقة بتدرّج الهوية: شارة المسودة ورقم النسخة، والعنوان والملخص،
/// وسطر آخر تحديث.
class LegalHeroCard extends StatelessWidget {
  const LegalHeroCard({super.key, required this.document});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = colors.onPrimary;
    final small = text.labelLarge?.copyWith(color: onCard);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  // شارة بيضاء شفافة فوق التدرّج كما في التصميم.
                  color: onCard.withValues(alpha: 0.2),
                  borderRadius: AppRadius.pillAll,
                ),
                child: Text(l10n.legalDraftBadge, style: small),
              ),
              Text.rich(
                TextSpan(
                  text: '${l10n.legalDraftWord} ',
                  children: [
                    TextSpan(
                      text: LegalDocument.version,
                      style: AppTextStyles.monoSmall.copyWith(color: onCard),
                    ),
                  ],
                ),
                style: text.labelMedium?.copyWith(color: onCard),
              ),
            ],
          ),
          Text(
            document.heroTitle(l10n),
            style: text.headlineLarge?.copyWith(color: onCard),
          ),
          Text(
            document.summary(l10n),
            style: text.bodyMedium?.copyWith(
              color: onCard.withValues(alpha: 0.9),
            ),
          ),
          Divider(height: 1, color: onCard.withValues(alpha: 0.25)),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              Text(l10n.legalLastUpdated, style: small),
              Text(l10n.legalGuidanceCopy, style: small),
            ],
          ),
        ],
      ),
    );
  }
}
