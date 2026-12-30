import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../../moderation/widgets/support_report_text.dart';
import '../model/admin_support_request_model.dart';
import 'admin_card_actions.dart';
import 'admin_expandable_text.dart';
import 'admin_note_box.dart';
import 'admin_person_cell.dart';

/// طلب دعم عند المدير: النوع ووقته، والموضوع، والتفاصيل بـ«عرض المزيد»،
/// وصاحبه، ثم «تم الحل» و«عرض الطالب». المحلول بوسم «تم الحل» ووقته ورد المدير إن كتبه.
class AdminSupportCard extends StatelessWidget {
  const AdminSupportCard({
    super.key,
    required this.request,
    required this.now,
    required this.isBusy,
    required this.onResolve,
    required this.onOpenStudent,
  });

  final AdminSupportRequestModel request;
  final DateTime now;
  final bool isBusy;

  /// null يعطّل الزر أثناء إجراء على طلب آخر.
  final VoidCallback? onResolve;
  final ValueChanged<String> onOpenStudent;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final resolvedAt = request.resolvedAt;
    final requesterId = request.requesterId;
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
                label: request.type.label(l10n, request.requesterGender),
                tone: AppChipTone.teal,
              ),
            ),
            trailing: Text(
              context.timeAgo(request.createdAt, now),
              style: muted,
            ),
          ),
          Text(
            request.subject,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          AdminExpandableText(text: request.details),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          AdminPersonCell(
            title: request.requesterName ?? l10n.adminReportDeletedAccount,
            username: request.requesterUsername,
            avatarName: request.requesterName,
          ),
          if (resolvedAt != null)
            Row(
              spacing: AppSpacing.sm,
              children: [
                AppStatusChip(
                  label: request.status.label(l10n),
                  tone: request.status.tone,
                ),
                Flexible(
                  child: Text(
                    l10n.adminSupportResolvedAt(
                      context.timeAgo(resolvedAt, now),
                    ),
                    style: muted,
                  ),
                ),
              ],
            ),
          if (request.reply case final reply? when reply.isNotEmpty)
            AdminNoteBox(text: l10n.supportReplyText(reply)),
          AdminCardActions(
            isBusy: isBusy,
            children: [
              if (request.isOpen)
                FilledButton(
                  onPressed: onResolve,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.secondary,
                    foregroundColor: colors.onSecondary,
                  ),
                  child: Text(
                    l10n.adminSupportResolve,
                    textAlign: TextAlign.center,
                  ),
                ),
              if (requesterId != null)
                TextButton(
                  onPressed: () => onOpenStudent(requesterId),
                  child: Text(
                    l10n.adminSupportViewStudent,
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
