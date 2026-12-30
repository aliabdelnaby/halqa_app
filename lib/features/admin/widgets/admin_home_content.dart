import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../model/admin_overview_model.dart';
import 'admin_stat_grid.dart';
import 'admin_stat_icon.dart';
import 'admin_stat_row_tile.dart';
import 'admin_stat_tile.dart';
import 'admin_waiting_card.dart';

/// رئيسية المدير: ما ينتظر المراجعة، ثم أرقام الطلاب والتبادلات والإشراف.
/// [onReports] و[onSupport] و[onSkills] تفتح أقسامها في تبويب البلاغات،
/// و[onSuspended] قائمة الموقوفين.
class AdminHomeContent extends StatelessWidget {
  const AdminHomeContent({
    super.key,
    required this.overview,
    required this.onReports,
    required this.onSupport,
    required this.onSkills,
    required this.onSuspended,
  });

  final AdminOverviewModel overview;
  final VoidCallback onReports;
  final VoidCallback onSupport;
  final VoidCallback onSkills;
  final VoidCallback onSuspended;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final o = overview;
    return AppScrollPage(
      children: [
        AdminWaitingCard(
          reports: o.openReports,
          support: o.openSupport,
          skills: o.pendingSkills,
          // البلاغات أولاً، ثم طلبات الدعم، ثم المهارات.
          onReview: o.openReports > 0
              ? onReports
              : o.openSupport > 0
              ? onSupport
              : onSkills,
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
              icon: Icons.person,
              tone: AdminStatTone.teal,
              value: o.maleStudents,
              label: l10n.adminStatMale,
            ),
            AdminStatTile(
              icon: Icons.person,
              value: o.femaleStudents,
              label: l10n.adminStatFemale,
            ),
            AdminStatTile(
              icon: Icons.person_add,
              tone: AdminStatTone.teal,
              value: o.newStudentsWeek,
              label: l10n.adminStatNewWeek,
            ),
          ],
        ),
        AdminStatRowTile(
          icon: Icons.block,
          value: o.suspendedStudents,
          label: l10n.adminStatSuspended,
          onTap: onSuspended,
        ),
        AppSectionTitle(text: l10n.adminHomeExchangesSection),
        AdminStatGrid(
          columns: 3,
          tiles: [
            AdminStatTile(
              icon: Icons.schedule,
              tone: AdminStatTone.warning,
              value: o.pendingRequests,
              label: l10n.adminStatPendingRequests,
            ),
            AdminStatTile(
              icon: Icons.event_available,
              value: o.upcomingSessions,
              label: l10n.adminStatUpcomingSessions,
            ),
            AdminStatTile(
              icon: Icons.task_alt,
              tone: AdminStatTone.teal,
              value: o.completedSessions,
              label: l10n.adminStatCompletedSessions,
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
              alert: true,
              onTap: onReports,
            ),
            AdminStatTile(
              icon: Icons.support_agent,
              value: o.openSupport,
              label: l10n.adminStatOpenSupport,
              alert: true,
              onTap: onSupport,
            ),
          ],
        ),
      ],
    );
  }
}
