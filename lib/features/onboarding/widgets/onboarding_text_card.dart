import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import 'onboarding_page_dots.dart';

/// بطاقة نص الترحيب: سطر صغير، ثم العنوان، ثم الوصف، ثم نقاط الصفحات.
class OnboardingTextCard extends StatelessWidget {
  const OnboardingTextCard({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.pageIndex,
    required this.pageCount,
  });

  final String eyebrow;
  final String title;
  final String body;
  final int pageIndex;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.xl,
      ),
      child: Column(
        children: [
          Text(
            eyebrow,
            textAlign: TextAlign.center,
            style: text.labelMedium?.copyWith(color: colors.secondary),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.displayMedium?.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            body,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          OnboardingPageDots(count: pageCount, current: pageIndex),
        ],
      ),
    );
  }
}
