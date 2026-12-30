import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/admin_student_details_model.dart';
import 'admin_skill_chip.dart';

/// «المهارات»: ما يعلّمه (بنفسجي) وما يتعلمه (تركوازي) كوسوم، والمكتوبة
/// بـ«أخرى» بزر حذف وسطر يشرحه.
class AdminStudentSkillsCard extends StatelessWidget {
  const AdminStudentSkillsCard({
    super.key,
    required this.teach,
    required this.learn,
    required this.onDelete,
  });

  final List<AdminStudentSkillModel> teach;
  final List<AdminStudentSkillModel> learn;

  /// null يعطّل الحذف أثناء إجراء آخر.
  final ValueChanged<AdminStudentSkillModel>? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    Widget group(
      String title,
      List<AdminStudentSkillModel> skills,
      AppChipTone tone,
    ) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Text(
          title,
          style: text.labelLarge?.copyWith(color: colors.onSurfaceVariant),
        ),
        if (skills.isEmpty)
          Text(
            l10n.adminStudentNoSkills,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          )
        else
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final s in skills)
                AdminSkillChip(
                  skill: s,
                  tone: tone,
                  onDelete: onDelete == null ? null : () => onDelete!(s),
                ),
            ],
          ),
      ],
    );
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminStudentSkills,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          group(l10n.adminStudentTeaches, teach, AppChipTone.purple),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          group(l10n.adminStudentLearns, learn, AppChipTone.teal),
          if ([...teach, ...learn].any((s) => s.custom))
            Text(
              l10n.adminSkillCustomHint,
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}
