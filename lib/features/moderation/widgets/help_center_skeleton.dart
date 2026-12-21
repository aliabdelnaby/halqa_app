import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// هياكل مركز المساعدة بلا نص: كبسولة البحث، وبطاقة الأسئلة بثلاثة مربعات.
class HelpCenterSkeleton extends StatelessWidget {
  const HelpCenterSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final soft = context.extraColors.purpleSoft;
    final bar = Theme.of(context).colorScheme.surfaceContainer;
    Widget pill(Color color, double height) => Container(
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.pillAll),
    );
    // سطر بعرض نسبي يبدأ من بداية السطر.
    Widget line(double widthFactor) => FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: pill(bar, AppSpacing.xxl),
    );
    Widget box(List<double> lines) => Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(color: soft, borderRadius: AppRadius.cardAll),
      child: Column(
        spacing: AppSpacing.sm,
        children: [for (final w in lines) line(w)],
      ),
    );
    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          pill(soft, AppSizes.inputHeight),
          AppCard(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                FractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: 0.55,
                  child: pill(soft, AppSpacing.xxl),
                ),
                box(const [0.7, 1, 0.75]),
                box(const [0.6]),
                box(const [0.75]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
