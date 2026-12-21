import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// هياكل الإنجازات بلا نص: بطاقة الأرقام، ثم وسامان متجاوران.
class AchievementsSkeleton extends StatelessWidget {
  const AchievementsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final soft = Theme.of(context).colorScheme.surfaceContainer;
    Widget block({double? height, double? width}) => Container(
      height: height,
      width: width,
      decoration: BoxDecoration(color: soft, borderRadius: AppRadius.cardAll),
    );
    Widget badge() => Expanded(
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.sm,
          children: [
            block(
              height: AppSizes.featureIconBox,
              width: AppSizes.featureIconBox,
            ),
            block(height: AppSpacing.md),
            block(height: AppSpacing.md),
          ],
        ),
      ),
    );
    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                Row(
                  children: [
                    Expanded(flex: 2, child: block(height: AppSpacing.xxl)),
                    const Spacer(),
                    Expanded(child: block(height: AppSpacing.xxl)),
                  ],
                ),
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    for (var i = 0; i < 3; i++)
                      Expanded(child: block(height: AppSizes.messageIconBox)),
                  ],
                ),
                block(height: AppSizes.progressBar),
              ],
            ),
          ),
          Row(spacing: AppSpacing.lg, children: [badge(), badge()]),
        ],
      ),
    );
  }
}
