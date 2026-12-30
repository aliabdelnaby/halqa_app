import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../model/admin_report_model.dart';
import 'admin_report_party_row.dart';
import '../../moderation/widgets/report_reason_text.dart';

/// بلاغ في لوحة المدير: السبب ووقته، والنص المكتوب، والطرفان، ثم «إغلاق
/// البلاغ» للمفتوح وزر الإيقاف أو إلغائه ما دام الحساب موجوداً.
class AdminReportCard extends StatelessWidget {
  const AdminReportCard({
    super.key,
    required this.report,
    required this.now,
    required this.isBusy,
    required this.onClose,
    required this.onToggleSuspension,
  });

  final AdminReportModel report;
  final DateTime now;
  final bool isBusy;

  /// null يعطّل الأزرار أثناء إجراء على بلاغ آخر.
  final VoidCallback? onClose;
  final VoidCallback? onToggleSuspension;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final closedAt = report.closedAt;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AppTrailingRow(
            leading: Text(
              report.reason.label(l10n),
              style: text.titleMedium?.copyWith(color: colors.onSurface),
            ),
            trailing: Text(
              context.timeAgo(report.createdAt, now),
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
          if (report.note case final note? when note.trim().isNotEmpty)
            Text(
              note,
              style: text.bodyMedium?.copyWith(color: colors.onSurface),
            ),
          AdminReportPartyRow(
            label: l10n.adminReportReported,
            username: report.reportedUsername,
            name: report.reportedName,
            chips: [
              if (report.reportedSuspended)
                AppStatusChip(
                  label: l10n.adminReportSuspended,
                  tone: AppChipTone.error,
                  icon: Icons.block,
                ),
              if (report.reportedOpenReports > 1)
                AppStatusChip(
                  label: l10n.adminReportOpenCount(report.reportedOpenReports),
                  tone: AppChipTone.warning,
                ),
            ],
          ),
          AdminReportPartyRow(
            label: l10n.adminReportReporter,
            username: report.reporterUsername,
          ),
          if (closedAt != null)
            Text(
              l10n.adminReportClosedAt(context.timeAgo(closedAt, now)),
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
          if (isBusy)
            const Center(
              child: SizedBox.square(
                dimension: AppSizes.iconMd,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          else ...[
            if (report.isOpen)
              FilledButton(
                onPressed: onClose,
                child: Text(l10n.adminReportClose),
              ),
            if (report.canSuspend)
              OutlinedButton(
                onPressed: onToggleSuspension,
                style: report.reportedSuspended
                    ? null
                    : OutlinedButton.styleFrom(
                        foregroundColor: colors.error,
                        side: BorderSide(color: colors.error),
                      ),
                child: Text(
                  report.reportedSuspended
                      ? l10n.adminReportUnsuspend
                      : l10n.adminReportSuspend,
                ),
              ),
          ],
        ],
      ),
    );
  }
}
