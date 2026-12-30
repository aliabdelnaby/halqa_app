import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_feature_icon_box.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/my_skill_model.dart';
import 'skill_icon_data.dart';
import 'skill_level_text.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بطاقة مهارة في «مهاراتي»: الأيقونة والاسم والتصنيف والمستوى، والضغط يفتح
/// تعديلها. أيقونة مهارات التعلم تركوازية.
class MySkillCard extends StatelessWidget {
  const MySkillCard({super.key, required this.skill, required this.onTap});

  final MySkillModel skill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final level = skill.level.label(l10n);
    return AppCard(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.cardAll,
          child: Tooltip(
            message: l10n.mySkillEditTooltip(skill.subject.title),
            excludeFromSemantics: true,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                spacing: AppSpacing.md,
                children: [
                  AppFeatureIconBox(
                    icon: skillIconData(skill.subject.iconKey),
                    teal: skill.kind == SkillKind.learn,
                  ),
                  // المستوى في نهاية السطر ويلتف بدل أن يدفع الاسم خارج البطاقة.
                  Expanded(
                    child: AppTrailingRow(
                      leading: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            skill.subject.title,
                            style: text.titleMedium?.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                          Text(
                            l10n.skillCategoryLevel(
                              skill.subject.categoryTitle ??
                                  l10n.skillSubjectOther,
                              level,
                            ),
                            style: text.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      trailing: AppStatusChip(
                        label: level,
                        tone: AppChipTone.purple,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
