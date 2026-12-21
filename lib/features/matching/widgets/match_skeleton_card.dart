import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// هيكل بطاقة تطابق أثناء التحميل أو تحت رسالة الخطأ، بلا نص.
class MatchSkeletonCard extends StatelessWidget {
  const MatchSkeletonCard({super.key});

  // نسب أطوال الأسطر الوهمية من عرض العمود.
  static const _lines = [0.8, 0.55, 0.9];

  @override
  Widget build(BuildContext context) {
    final strong = Theme.of(context).colorScheme.surfaceContainerHigh;
    final soft = context.extraColors.purpleSoft;
    Widget block(Color color, {double? height, BoxShape? shape}) => Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        shape: shape ?? BoxShape.rectangle,
        borderRadius: shape == null ? AppRadius.cardAll : null,
      ),
    );
    return ExcludeSemantics(
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            Row(
              spacing: AppSpacing.md,
              children: [
                SizedBox.square(
                  dimension: AppSizes.avatarLg,
                  child: block(strong, shape: BoxShape.circle),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.sm,
                    children: [
                      for (final (i, width) in _lines.indexed)
                        FractionallySizedBox(
                          widthFactor: width,
                          child: block(
                            i == 0 ? strong : soft,
                            height: AppSpacing.md,
                          ),
                        ),
                    ],
                  ),
                ),
                SizedBox.square(
                  dimension: AppSizes.matchScoreRing,
                  child: block(strong, shape: BoxShape.circle),
                ),
              ],
            ),
            block(soft, height: AppSizes.buttonHeight),
            block(strong, height: AppSizes.buttonHeight),
          ],
        ),
      ),
    );
  }
}
