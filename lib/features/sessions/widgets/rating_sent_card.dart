import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../achievements/model/completed_exchange_model.dart';
import '../../auth/model/registration_model.dart';

/// «تم إرسال تقييمك» بنقاط التبادل وزر العودة إلى جلساتي.
class RatingSentCard extends StatelessWidget {
  const RatingSentCard({super.key, required this.gender, required this.onBack});

  final StudentGender gender;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: AppSizes.successCircle,
            height: AppSizes.successCircle,
            decoration: BoxDecoration(
              color: extra.turquoiseSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle,
              size: AppSizes.ratingStar,
              color: colors.secondary,
            ),
          ),
          Text(
            l10n.ratingSentTitle(gender.name),
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(color: colors.onSurface),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              gradient: extra.brandGradient,
              borderRadius: AppRadius.pillAll,
            ),
            child: Text(
              l10n.ratingSentPoints(CompletedExchangeModel.pointsPerExchange),
              style: text.labelLarge?.copyWith(color: context.extraColors.onBrandGradient),
            ),
          ),
          Text(
            l10n.ratingSentBody(gender.name),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          AppPrimaryButton(label: l10n.ratingBackToSessions, onPressed: onBack),
        ],
      ),
    );
  }
}
