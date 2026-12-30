import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/admin_student_model.dart';

/// طالب في قائمة المدير: الحروف، والاسم بوسم «موقوف» أو عدد البلاغات، واسم
/// المستخدم والصف، وعدد التبادلات بسهم يفتح بياناته.
class AdminStudentTile extends StatelessWidget {
  const AdminStudentTile({
    super.key,
    required this.student,
    required this.onTap,
  });

  final AdminStudentModel student;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final stage = student.stage;
    final grade = student.grade;
    final user = '\u2066@${student.username}\u2069';
    return AppCard(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.cardAll,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              AppAvatar(
                name: student.name,
                size: AppSizes.avatarLg,
                branded: true,
              ),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: AppSpacing.xs,
                  children: [
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          student.name,
                          style: text.titleMedium?.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        if (student.suspended)
                          AppStatusChip(
                            label: l10n.adminReportSuspended,
                            tone: AppChipTone.outline,
                          )
                        else if (student.openReports > 0)
                          AppStatusChip(
                            label: l10n.adminStudentReportsBadge(
                              student.openReports,
                            ),
                            tone: AppChipTone.error,
                          ),
                      ],
                    ),
                    Text(
                      stage == null || grade == null
                          ? user
                          : '$user • ${stage.gradeName(l10n, grade)}',
                      style: text.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: Text(
                  l10n.adminStudentExchanges(student.exchanges),
                  textAlign: TextAlign.end,
                  style: text.labelLarge?.copyWith(color: colors.onSurface),
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: AppSizes.iconMd,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
