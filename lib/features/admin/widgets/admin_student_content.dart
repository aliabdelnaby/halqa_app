import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/rating_text.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../model/admin_student_details_model.dart';
import 'admin_mini_stat.dart';
import 'admin_stat_grid.dart';
import 'admin_student_actions_card.dart';
import 'admin_student_bio_card.dart';
import 'admin_student_header.dart';
import 'admin_student_reports_card.dart';
import 'admin_student_skills_card.dart';

/// محتوى «بيانات الطالب»: الرأس، والأرقام، والنبذة (ومسحها)، والمهارات (وحذف المكتوبة منها)، والبلاغات،
/// وإجراءات المدير.
class AdminStudentContent extends StatelessWidget {
  const AdminStudentContent({
    super.key,
    required this.details,
    required this.isBusy,
    required this.onEditGrade,
    required this.onToggleSuspension,
    required this.onDeleteSkill,
    required this.onClearBio,
  });

  final AdminStudentDetailsModel details;
  final bool isBusy;
  final VoidCallback onEditGrade;
  final VoidCallback onToggleSuspension;
  final ValueChanged<AdminStudentSkillModel> onDeleteSkill;
  final VoidCallback onClearBio;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final s = details.student;
    return AppScrollPage(
      children: [
        AdminStudentHeader(details: details),
        AdminStatGrid(
          columns: 3,
          minWidthFactor: 0.75,
          tiles: [
            AdminMiniStat(
              value: '${details.sessions}',
              label: l10n.adminStudentSessions,
            ),
            AdminMiniStat(
              value: '${s.exchanges}',
              label: l10n.adminStudentCompleted,
            ),
            AdminMiniStat(
              value: context.ratingText(details.rating),
              label: l10n.adminStudentRating,
            ),
            AdminMiniStat(
              value: '${details.noShows}',
              label: l10n.adminStudentNoShows,
              alert: details.noShows > 0,
            ),
            AdminMiniStat(
              value: '${s.openReports}',
              label: l10n.adminStudentOpenReports,
              alert: s.openReports > 0,
            ),
          ],
        ),
        AdminStudentBioCard(
          bio: details.bio,
          onClear: isBusy ? null : onClearBio,
        ),
        AdminStudentSkillsCard(
          teach: details.teach,
          learn: details.learn,
          onDelete: isBusy ? null : onDeleteSkill,
        ),
        AdminStudentReportsCard(reports: details.reports),
        AdminStudentActionsCard(
          suspended: s.suspended,
          isBusy: isBusy,
          onEditGrade: onEditGrade,
          onToggleSuspension: onToggleSuspension,
        ),
      ],
    );
  }
}
