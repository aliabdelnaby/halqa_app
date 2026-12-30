import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../../moderation/widgets/report_reason_text.dart';
import '../model/admin_report_model.dart';
import 'admin_card_actions.dart';
import 'admin_note_box.dart';
import 'admin_report_parties.dart';
import 'admin_suspend_button.dart';

/// بلاغ في لوحة المدير: السبب ووقته، ونص البلاغ، والطرفان، وتنبيه بعدد
/// البلاغات المفتوحة على الطالب، و«عرض المحادثة» أو «لا توجد محادثات بينهما»، ثم «إغلاق البلاغ» للمفتوح وزر الإيقاف.
class AdminReportCard extends StatelessWidget {
  const AdminReportCard({
    super.key,
    required this.report,
    required this.now,
    required this.isBusy,
    required this.onClose,
    required this.onToggleSuspension,
    required this.onOpenStudent,
    required this.onOpenChat,
  });

  final AdminReportModel report;
  final DateTime now;
  final bool isBusy;

  /// null يعطّل الأزرار أثناء إجراء على بلاغ آخر.
  final VoidCallback? onClose;
  final VoidCallback? onToggleSuspension;
  final ValueChanged<String> onOpenStudent;

  /// يظهر حين يكون بين الطرفين جلسات فيها رسائل.
  final VoidCallback onOpenChat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final closedAt = report.closedAt;
    final muted = text.bodySmall?.copyWith(color: colors.onSurfaceVariant);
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
                label: report.reason.label(l10n),
                tone: AppChipTone.error,
              ),
            ),
            trailing: Text(
              context.timeAgo(report.createdAt, now),
              style: muted,
            ),
          ),
          if (report.note case final note? when note.trim().isNotEmpty)
            AdminNoteBox(text: note),
          AdminReportParties(report: report, onOpenStudent: onOpenStudent),
          if (report.isOpen && report.reportedOpenReports > 1)
            Row(
              spacing: AppSpacing.sm,
              children: [
                Icon(
                  Icons.warning_rounded,
                  size: AppSizes.iconMd,
                  color: colors.error,
                ),
                Expanded(
                  child: Text(
                    l10n.adminReportOpenOnStudent(report.reportedOpenReports),
                    style: text.bodyMedium?.copyWith(color: colors.error),
                  ),
                ),
              ],
            ),
          if (report.chatSessions > 0)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: onOpenChat,
                icon: const Icon(Icons.forum_outlined, size: AppSizes.iconMd),
                label: Text(l10n.adminReportViewChat),
              ),
            )
          else
            Text(l10n.adminReportNoChats, style: muted),
          if (closedAt != null)
            Text(
              l10n.adminReportClosedAt(context.timeAgo(closedAt, now)),
              style: muted,
            ),
          AdminCardActions(
            isBusy: isBusy,
            children: [
              if (report.isOpen)
                OutlinedButton(
                  onPressed: onClose,
                  child: Text(
                    l10n.adminReportClose,
                    textAlign: TextAlign.center,
                  ),
                ),
              if (report.canSuspend)
                AdminSuspendButton(
                  suspended: report.reportedSuspended,
                  onPressed: onToggleSuspension,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
