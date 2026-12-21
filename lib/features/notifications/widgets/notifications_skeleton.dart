import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// هياكل الإشعارات بلا نص: عنوان مجموعة وثلاث بطاقات.
class NotificationsSkeleton extends StatelessWidget {
  const NotificationsSkeleton({super.key});

  // نسب أطوال الأسطر في كل بطاقة من عرض العمود.
  static const _cards = [
    [0.65, 1.0, 0.4],
    [0.55, 0.8, 0.5],
    [0.7, 0.9, 0.3],
  ];

  @override
  Widget build(BuildContext context) {
    final soft = context.extraColors.purpleSoft;
    Widget bar(double width) => FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: width,
      child: Container(
        height: AppSpacing.lg,
        decoration: BoxDecoration(color: soft, borderRadius: AppRadius.pillAll),
      ),
    );
    return ExcludeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: SizedBox(width: AppSizes.headerSkeletonPill, child: bar(1)),
          ),
          for (final lines in _cards)
            AppCard(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  Container(
                    width: AppSizes.avatarMd,
                    height: AppSizes.avatarMd,
                    decoration: BoxDecoration(
                      color: soft,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      spacing: AppSpacing.sm,
                      children: [for (final width in lines) bar(width)],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
