import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/admin_student_details_model.dart';

/// وسم مهارة في صفحة الطالب، والمكتوبة بـ«أخرى» بزر × لحذفها. [onDelete]
/// null يعطّل الحذف أثناء إجراء آخر.
class AdminSkillChip extends StatelessWidget {
  const AdminSkillChip({
    super.key,
    required this.skill,
    required this.tone,
    required this.onDelete,
  });

  final AdminStudentSkillModel skill;
  final AppChipTone tone;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final chip = AppStatusChip(label: skill.title, tone: tone);
    if (!skill.custom) return chip;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.xs,
      children: [
        Flexible(child: chip),
        IconButton(
          onPressed: onDelete,
          tooltip: context.l10n.adminSkillDelete,
          visualDensity: VisualDensity.compact,
          icon: Icon(
            Icons.close,
            size: AppSizes.iconMd,
            color: Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );
  }
}
