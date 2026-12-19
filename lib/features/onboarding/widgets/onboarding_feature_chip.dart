import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/onboarding_page_model.dart';

/// بطاقة ميزة صغيرة: أيقونة ملوّنة فوق نص قصير.
class OnboardingFeatureChip extends StatelessWidget {
  const OnboardingFeatureChip({super.key, required this.feature});

  final OnboardingFeature feature;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final iconColor = feature.accent == OnboardingAccent.primary
        ? colors.primary
        : colors.secondary;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      // في المنتصف لأن البطاقة تتمدد لارتفاع أطول بطاقة مجاورة.
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: AppSpacing.xs,
        children: [
          Icon(feature.icon, size: AppSizes.iconSm, color: iconColor),
          Text(
            feature.label,
            // سطران للنصوص الطويلة (الإنجليزية أو الخط المكبّر) بدل القص.
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
