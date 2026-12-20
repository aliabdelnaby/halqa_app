import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_feature_icon_box.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/trending_skill_model.dart';
import 'skill_icon_data.dart';

/// صف مهارة رائجة: أيقونة، والاسم، والمجال والمراحل، ووسم «استكشف».
class TrendingSkillTile extends StatelessWidget {
  const TrendingSkillTile({
    super.key,
    required this.skill,
    required this.tealIcon,
    required this.onExplore,
  });

  final TrendingSkillModel skill;
  final bool tealIcon;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      // Material شفافة حتى يظهر أثر الضغط فوق خلفية البطاقة.
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onExplore,
          borderRadius: AppRadius.cardAll,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Row(
              spacing: AppSpacing.md,
              children: [
                AppFeatureIconBox(
                  icon: skillIconData(skill.iconKey),
                  teal: tealIcon,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        skill.title,
                        style: text.titleMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        l10n.stageGradeLine(
                          skill.categoryTitle,
                          stagesText(l10n, skill.stages),
                        ),
                        style: text.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: AppStatusChip(
                    label: l10n.exploreAction,
                    tone: AppChipTone.teal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
