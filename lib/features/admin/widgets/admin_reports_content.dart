import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../model/admin_report_model.dart';
import '../viewmodel/admin_reports_state.dart';
import 'admin_report_card.dart';

/// تنبيه اللوحة، وتبويبا «مفتوحة / مغلقة» بعدّاد، ثم البلاغات أو رسالة فارغة.
class AdminReportsContent extends StatelessWidget {
  const AdminReportsContent({
    super.key,
    required this.state,
    required this.onTab,
    required this.onClose,
    required this.onToggleSuspension,
  });

  final AdminReportsState state;
  final ValueChanged<AdminReportStatus> onTab;
  final ValueChanged<AdminReportModel> onClose;
  final ValueChanged<AdminReportModel> onToggleSuspension;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = DateTime.now();
    final open = state.tab == AdminReportStatus.open;
    final idle = state.busyId == null;
    return AppScrollPage(
      children: [
        AppNoteCard(
          icon: Icons.admin_panel_settings_outlined,
          tone: AppNoteTone.teal,
          text: l10n.adminReportsNote,
        ),
        AppSegmentedTabs(
          labels: [l10n.adminReportsOpen, l10n.adminReportsClosed],
          counts: [for (final s in AdminReportStatus.values) state.countOf(s)],
          selectedIndex: state.tab.index,
          onChanged: (i) => onTab(AdminReportStatus.values[i]),
        ),
        if (state.visible.isEmpty)
          MatchesMessageCard(
            icon: open ? Icons.verified_user_outlined : Icons.inbox_outlined,
            title: open
                ? l10n.adminReportsEmptyOpenTitle
                : l10n.adminReportsEmptyClosedTitle,
            body: open
                ? l10n.adminReportsEmptyOpenBody
                : l10n.adminReportsEmptyClosedBody,
          )
        else
          for (final report in state.visible)
            AdminReportCard(
              key: ValueKey(report.id),
              report: report,
              now: now,
              isBusy: state.busyId == report.id,
              onClose: idle ? () => onClose(report) : null,
              onToggleSuspension: idle
                  ? () => onToggleSuspension(report)
                  : null,
            ),
      ],
    );
  }
}
