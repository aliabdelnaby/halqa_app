import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../../skills/model/my_skill_model.dart';
import '../model/admin_skill_review_model.dart';
import 'admin_card_actions.dart';
import 'admin_person_cell.dart';

/// مهارة للمراجعة: نوعها ووقتها، واسمها، وصاحبها (يفتح بياناته)، ثم «مقبولة»
/// و«حذف».
class AdminSkillReviewCard extends StatelessWidget {
  const AdminSkillReviewCard({
    super.key,
    required this.skill,
    required this.now,
    required this.isBusy,
    required this.onApprove,
    required this.onDelete,
    required this.onOpenStudent,
  });

  final AdminSkillReviewModel skill;
  final DateTime now;
  final bool isBusy;

  /// null يعطّل الزرين أثناء إجراء على مهارة أخرى.
  final VoidCallback? onApprove;
  final VoidCallback? onDelete;
  final VoidCallback onOpenStudent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final teach = skill.kind == SkillKind.teach;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppTrailingRow(
            leading: Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppStatusChip(
                label: teach
                    ? l10n.adminSkillReviewTeach
                    : l10n.adminSkillReviewLearn,
                tone: teach ? AppChipTone.teal : AppChipTone.purple,
              ),
            ),
            trailing: Text(
              context.timeAgo(skill.createdAt, now),
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          Text(
            skill.title,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          AdminPersonCell(
            title: skill.ownerName ?? l10n.adminReportDeletedAccount,
            username: skill.ownerUsername,
            avatarName: skill.ownerName,
            onTap: onOpenStudent,
          ),
          AdminCardActions(
            isBusy: isBusy,
            children: [
              OutlinedButton(
                onPressed: onApprove,
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.secondary,
                  side: BorderSide(color: colors.secondary),
                ),
                child: Text(
                  l10n.adminSkillReviewApprove,
                  textAlign: TextAlign.center,
                ),
              ),
              FilledButton(
                onPressed: onDelete,
                style: FilledButton.styleFrom(
                  backgroundColor: colors.error,
                  foregroundColor: colors.onError,
                ),
                child: Text(
                  l10n.adminSkillDeleteConfirm,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
