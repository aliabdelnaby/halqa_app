import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';

/// بطاقة مهارات (تعلّمتها أو علّمتها): عنوان بأيقونة ثم وسوم المهارات.
class AchievementsSkillsCard extends StatelessWidget {
  const AchievementsSkillsCard({
    super.key,
    required this.icon,
    required this.title,
    required this.skills,
    required this.tone,
  });

  final IconData icon;
  final String title;
  final List<String> skills;
  final AppChipTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(
                icon,
                size: AppSizes.iconMd,
                color: tone == AppChipTone.teal
                    ? colors.secondary
                    : colors.primary,
              ),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final skill in skills)
                AppStatusChip(label: skill, tone: tone),
            ],
          ),
        ],
      ),
    );
  }
}
