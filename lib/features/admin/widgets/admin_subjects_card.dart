import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../matching/widgets/match_choice_pill.dart';
import '../model/admin_subject_model.dart';
import 'admin_subject_row.dart';

/// «المواد الدراسية»: زر «إضافة مادة»، ثم المواد الأساسية والاختيارية
/// بمفتاح تفعيل لكل مادة. [enabled] false أثناء حفظ تعديل.
class AdminSubjectsCard extends StatelessWidget {
  const AdminSubjectsCard({
    super.key,
    required this.subjects,
    required this.enabled,
    required this.onAdd,
    required this.onEdit,
    required this.onActiveChanged,
  });

  final List<AdminSubjectModel> subjects;
  final bool enabled;
  final VoidCallback onAdd;
  final ValueChanged<AdminSubjectModel> onEdit;
  final void Function(AdminSubjectModel subject, bool active) onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final groups = {
      AdminSubjectGroup.core: l10n.skillSubjectGroupCore,
      AdminSubjectGroup.elective: l10n.skillSubjectGroupElective,
    };
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Text(
                  l10n.adminSubjectsTitle,
                  style: text.titleMedium?.copyWith(color: colors.onSurface),
                ),
              ),
              Flexible(
                child: MatchChoicePill(
                  label: l10n.adminSubjectAdd,
                  icon: Icons.add,
                  selected: false,
                  borderless: true,
                  background: context.extraColors.purpleSoft,
                  foreground: colors.primary,
                  onTap: () {
                    if (enabled) onAdd();
                  },
                ),
              ),
            ],
          ),
          if (subjects.isEmpty)
            Text(
              l10n.adminSubjectsEmpty,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          for (final MapEntry(key: group, value: title) in groups.entries)
            if (subjects.any((s) => s.group == group)) ...[
              Padding(
                padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
                child: Text(
                  title,
                  style: text.labelLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
              for (final s in subjects.where((s) => s.group == group))
                AdminSubjectRow(
                  key: ValueKey(s.id),
                  subject: s,
                  onTap: enabled ? () => onEdit(s) : null,
                  onActiveChanged: enabled
                      ? (active) => onActiveChanged(s, active)
                      : null,
                ),
            ],
        ],
      ),
    );
  }
}
