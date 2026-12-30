import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';

/// «المهارات»: ما يعلّمه (بنفسجي) وما يتعلمه (تركوازي) كوسوم.
class AdminStudentSkillsCard extends StatelessWidget {
  const AdminStudentSkillsCard({
    super.key,
    required this.teach,
    required this.learn,
  });

  final List<String> teach;
  final List<String> learn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    Widget group(String title, List<String> skills, AppChipTone tone) => Column(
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
              for (final s in skills) AppStatusChip(label: s, tone: tone),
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
        ],
      ),
    );
  }
}
