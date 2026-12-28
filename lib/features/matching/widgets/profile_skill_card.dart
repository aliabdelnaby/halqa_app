import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_feature_icon_box.dart';
import '../../skills/model/profile_skill_model.dart';
import '../../skills/widgets/skill_icon_data.dart';

/// بطاقة مهارة في الملف: أيقونة ثم الاسم والوصف. تركوازية لمهارات التعلم.
class ProfileSkillCard extends StatelessWidget {
  const ProfileSkillCard({super.key, required this.skill, this.teal = false});

  final ProfileSkillModel skill;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          AppFeatureIconBox(icon: skillIconData(skill.iconKey), teal: teal),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  skill.title,
                  style: text.titleLarge?.copyWith(color: colors.onSurface),
                ),
                // الوصف من «الدروس أو الوحدات» الاختياري، فقد يكون فارغاً.
                if (skill.description.isNotEmpty)
                  Text(
                    skill.description,
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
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
