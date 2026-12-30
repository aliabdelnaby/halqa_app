import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../../moderation/widgets/report_reason_text.dart';
import '../model/admin_report_model.dart';
import '../model/admin_student_details_model.dart';

/// «البلاغات على هذا الطالب»: السبب والحالة، والنص، والوقت، الأحدث أولاً.
class AdminStudentReportsCard extends StatelessWidget {
  const AdminStudentReportsCard({super.key, required this.reports});

  final List<AdminStudentReportModel> reports;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();
    final muted = text.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminStudentReports,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          if (reports.isEmpty)
            Text(
              l10n.adminStudentNoReports,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          for (final r in reports)
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: colors.surfaceContainerLow,
                borderRadius: AppRadius.inputAll,
                border: Border.all(color: colors.surfaceContainerHigh),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  AppTrailingRow(
                    leading: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: AppStatusChip(
                        label: r.reason.label(l10n),
                        tone: AppChipTone.error,
                      ),
                    ),
                    trailing: Text(
                      r.status == AdminReportStatus.open
                          ? l10n.adminReportStatusOpen
                          : l10n.adminReportStatusClosed,
                      style: text.labelLarge?.copyWith(
                        color: r.status == AdminReportStatus.open
                            ? colors.error
                            : colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (r.note case final note? when note.trim().isNotEmpty)
                    Text(
                      note,
                      style: text.bodyMedium?.copyWith(color: colors.onSurface),
                    ),
                  Text(context.timeAgo(r.createdAt, now), style: muted),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
