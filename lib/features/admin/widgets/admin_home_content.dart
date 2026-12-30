import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../model/admin_overview_model.dart';
import 'admin_stat_grid.dart';
import 'admin_stat_tile.dart';

/// رئيسية المدير: ما ينتظر المراجعة، ثم أرقام الطلاب والتبادلات والمراجعة.
/// [onReview] يفتح تبويب البلاغات والدعم.
class AdminHomeContent extends StatelessWidget {
  const AdminHomeContent({
    super.key,
    required this.overview,
    required this.onReview,
  });

  final AdminOverviewModel overview;
  final VoidCallback onReview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;
    final waiting = o.awaitingReview;
    return AppScrollPage(
      children: [
        AppNoteCard(
          icon: waiting > 0 ? Icons.pending_actions : Icons.task_alt,
          tone: waiting > 0 ? AppNoteTone.purple : AppNoteTone.success,
          text: waiting > 0
              ? l10n.adminHomeWaiting(o.openReports, o.openSupport)
              : l10n.adminHomeNothingWaiting,
        ),
        AppSectionTitle(text: l10n.adminHomeStudentsSection),
        AdminStatGrid(
          tiles: [
            AdminStatTile(
              icon: Icons.groups,
              value: o.students,
              label: l10n.adminStatStudents,
            ),
            AdminStatTile(
              icon: Icons.person_add_alt,
              value: o.newStudentsWeek,
              label: l10n.adminStatNewWeek,
            ),
            AdminStatTile(
              icon: Icons.boy,
              value: o.maleStudents,
              label: l10n.adminStatMale,
            ),
            AdminStatTile(
              icon: Icons.girl,
              value: o.femaleStudents,
              label: l10n.adminStatFemale,
            ),
          ],
        ),
        AppSectionTitle(text: l10n.adminHomeExchangesSection),
        AdminStatGrid(
          tiles: [
            AdminStatTile(
              icon: Icons.event_available,
              value: o.upcomingSessions,
              label: l10n.adminStatUpcomingSessions,
            ),
            AdminStatTile(
              icon: Icons.task_alt,
              value: o.completedSessions,
              label: l10n.adminStatCompletedSessions,
            ),
            AdminStatTile(
              icon: Icons.swap_horiz,
              value: o.pendingRequests,
              label: l10n.adminStatPendingRequests,
            ),
          ],
        ),
        AppSectionTitle(text: l10n.adminHomeReviewSection),
        AdminStatGrid(
          tiles: [
            AdminStatTile(
              icon: Icons.flag,
              value: o.openReports,
              label: l10n.adminStatOpenReports,
              highlight: true,
              onTap: onReview,
            ),
            AdminStatTile(
              icon: Icons.support_agent,
              value: o.openSupport,
              label: l10n.adminStatOpenSupport,
              highlight: true,
              onTap: onReview,
            ),
            AdminStatTile(
              icon: Icons.block,
              value: o.suspendedStudents,
              label: l10n.adminStatSuspended,
            ),
          ],
        ),
      ],
    );
  }
}
