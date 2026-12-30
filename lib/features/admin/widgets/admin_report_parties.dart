import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/admin_report_model.dart';
import 'admin_person_cell.dart';

/// طرفا البلاغ: المُبلِّغ ← المُبلَّغ عنه (باسمه ووسم «موقوف»). الضغط على
/// المُبلَّغ عنه يفتح بياناته.
class AdminReportParties extends StatelessWidget {
  const AdminReportParties({
    super.key,
    required this.report,
    required this.onOpenStudent,
  });

  final AdminReportModel report;
  final ValueChanged<String> onOpenStudent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final reportedId = report.reportedId;
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Expanded(
          child: AdminPersonCell(
            title: l10n.adminReportReporter,
            username: report.reporterUsername,
          ),
        ),
        // تنعكس تلقائياً فتشير من المُبلِّغ إلى المُبلَّغ عنه في اللغتين.
        Icon(
          Icons.arrow_forward,
          size: AppSizes.iconMd,
          color: colors.onSurfaceVariant,
        ),
        Expanded(
          child: AdminPersonCell(
            title: l10n.adminReportReportedName(
              report.reportedName ?? l10n.adminReportDeletedAccount,
            ),
            username: report.reportedUsername,
            avatarName: report.reportedName,
            onTap: reportedId == null ? null : () => onOpenStudent(reportedId),
            chips: [
              if (report.reportedSuspended)
                AppStatusChip(
                  label: l10n.adminReportSuspended,
                  tone: AppChipTone.outline,
                ),
            ],
          ),
        ),
      ],
    );
  }
}
