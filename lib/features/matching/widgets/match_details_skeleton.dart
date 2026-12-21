import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// هياكل تفاصيل التطابق أثناء التحميل وتحت رسالة الخطأ: الطرفان، والمهارتان،
/// والأسطر. بلا نص.
class MatchDetailsSkeleton extends StatelessWidget {
  const MatchDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final soft = context.extraColors.purpleSoft;
    Widget bar(double widthFactor, {double height = AppSpacing.xl}) =>
        FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: widthFactor,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: soft,
              borderRadius: AppRadius.pillAll,
            ),
          ),
        );
    Widget party() => Expanded(
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          Container(
            width: AppSizes.avatarLg,
            height: AppSizes.avatarLg,
            decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
          ),
          bar(0.7, height: AppSpacing.lg),
        ],
      ),
    );
    Widget box() => Expanded(
      child: Container(
        height: AppSizes.avatarXl,
        decoration: BoxDecoration(color: soft, borderRadius: AppRadius.cardAll),
      ),
    );
    Widget card(List<Widget> children) => AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: children,
      ),
    );
    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          card([
            bar(0.4),
            Row(
              children: [
                party(),
                Container(
                  width: AppSizes.iconButton,
                  height: AppSizes.iconLg,
                  decoration: BoxDecoration(
                    color: soft,
                    borderRadius: AppRadius.inputAll,
                  ),
                ),
                party(),
              ],
            ),
          ]),
          card([
            bar(0.5),
            Row(spacing: AppSpacing.md, children: [box(), box()]),
          ]),
          card([
            bar(0.55),
            bar(1, height: AppSpacing.md),
            bar(0.85, height: AppSpacing.md),
            bar(0.75, height: AppSpacing.md),
          ]),
        ],
      ),
    );
  }
}
