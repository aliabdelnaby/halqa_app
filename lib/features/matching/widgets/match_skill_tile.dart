import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// مربع مهارة في ملخص التبادل: من يعلّمها، واسمها، والمستوى.
/// التركوازي لما يعلّمك الزميل، والبنفسجي لما تعلّمه أنت.
class MatchSkillTile extends StatelessWidget {
  const MatchSkillTile({
    super.key,
    required this.caption,
    required this.skill,
    required this.level,
    this.teal = false,
  });

  final String caption;
  final String skill;
  final String level;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final extra = context.extraColors;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: teal ? extra.turquoiseSoft : extra.purpleSoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.xs,
        children: [
          Text(
            caption,
            style: text.labelLarge?.copyWith(
              color: teal ? colors.secondary : colors.primary,
            ),
          ),
          Text(
            skill,
            style: text.titleLarge?.copyWith(color: colors.onSurface),
          ),
          Text(
            level,
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
