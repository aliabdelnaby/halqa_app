import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_feature_icon_box.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';

/// الحالة الفارغة لتبويب في «مهاراتي»: أيقونة ودعوة وزر «إضافة مهارة».
class MySkillsEmptyCard extends StatelessWidget {
  const MySkillsEmptyCard({
    super.key,
    required this.kind,
    required this.gender,
    required this.onAdd,
  });

  final SkillKind kind;
  final StudentGender gender;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final teach = kind == SkillKind.teach;
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xxl * 2),
      child: AppCard(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          spacing: AppSpacing.lg,
          children: [
            AppFeatureIconBox(
              icon: teach ? Icons.school : Icons.lightbulb,
              teal: true,
            ),
            Text(
              teach
                  ? l10n.mySkillsEmptyTeach(gender.name)
                  : l10n.mySkillsEmptyLearn(gender.name),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            AppPrimaryButton(
              label: l10n.mySkillsAddSkill,
              leadingIcon: Icons.add,
              expanded: false,
              onPressed: onAdd,
            ),
          ],
        ),
      ),
    );
  }
}
