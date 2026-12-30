import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/admin_subject_model.dart';
import 'admin_subject_row.dart';

/// بطاقة مجموعة في صفحة المواد (الأساسية أو الاختيارية): العنوان بعدد
/// موادها، ثم صف لكل مادة بمفتاح تفعيل. [enabled] false أثناء حفظ تعديل.
class AdminSubjectGroupCard extends StatelessWidget {
  const AdminSubjectGroupCard({
    super.key,
    required this.group,
    required this.subjects,
    required this.enabled,
    required this.onEdit,
    required this.onActiveChanged,
  });

  final AdminSubjectGroup group;
  final List<AdminSubjectModel> subjects;
  final bool enabled;
  final ValueChanged<AdminSubjectModel> onEdit;
  final void Function(AdminSubjectModel subject, bool active) onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final title = switch (group) {
      AdminSubjectGroup.core => l10n.skillSubjectGroupCore,
      AdminSubjectGroup.elective => l10n.skillSubjectGroupElective,
    };
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: text.titleMedium?.copyWith(color: colors.onSurface),
                ),
              ),
              Text(
                '${subjects.length}',
                style: text.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
          for (final s in subjects)
            AdminSubjectRow(
              key: ValueKey(s.id),
              subject: s,
              onTap: enabled ? () => onEdit(s) : null,
              onActiveChanged: enabled
                  ? (active) => onActiveChanged(s, active)
                  : null,
            ),
        ],
      ),
    );
  }
}
