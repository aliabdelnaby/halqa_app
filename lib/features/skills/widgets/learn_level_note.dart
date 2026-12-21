import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';
import 'skill_level_text.dart';

/// مستوى مهارة التعلم ثابت «مبتدئ» مع سطر يوضح السبب.
class LearnLevelNote extends StatelessWidget {
  const LearnLevelNote({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Text(
          l10n.skillFormLearnLevel,
          style: text.labelLarge?.copyWith(color: colors.onSurface),
        ),
        AppStatusChip(
          label: SkillLevel.beginner.label(l10n),
          tone: AppChipTone.purple,
        ),
        Text(
          l10n.skillFormLearnLevelNote(gender.name),
          style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
