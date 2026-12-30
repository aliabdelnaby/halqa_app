import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';
import 'support_report_text.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بند في «بلاغاتي»: «النوع — الموضوع» ووقته، ووسم الحالة في النهاية، ثم رد فريق الدعم إن وُجد.
class SupportReportTile extends StatelessWidget {
  const SupportReportTile({
    super.key,
    required this.report,
    required this.gender,
    required this.now,
  });

  final SupportReportModel report;
  final StudentGender gender;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          AppTrailingRow(
            leading: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.helpReportTitle(
                    report.type.label(l10n, gender),
                    report.subject,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleSmall?.copyWith(color: colors.onSurface),
                ),
                Text(
                  context.timeAgo(report.createdAt, now),
                  style: text.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            trailing: AppStatusChip(
              label: report.status.label(l10n),
              tone: report.status.tone,
            ),
          ),
          if (report.reply case final reply? when reply.isNotEmpty)
            Text(
              l10n.supportReplyText(reply),
              style: text.bodyMedium?.copyWith(color: colors.onSurface),
            ),
        ],
      ),
    );
  }
}
