import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../../matching/widgets/matches_message_card.dart';
import '../model/blocked_student_model.dart';
import '../viewmodel/blocked_students_state.dart';
import 'blocked_student_tile.dart';

/// قائمة المحظورين مع تنبيه في أعلاها، أو رسالة فارغة.
class BlockedStudentsContent extends StatelessWidget {
  const BlockedStudentsContent({
    super.key,
    required this.state,
    required this.gender,
    required this.onUnblock,
  });

  final BlockedStudentsState state;
  final StudentGender gender;
  final ValueChanged<BlockedStudentModel> onUnblock;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final g = gender.name;
    final busyId = state.unblockingId;
    return AppScrollPage(
      children: [
        AppNoteCard(
          icon: Icons.shield_outlined,
          tone: AppNoteTone.teal,
          text: l10n.blockedNote(g),
        ),
        if (state.students.isEmpty)
          MatchesMessageCard(
            icon: Icons.block,
            title: l10n.blockedEmptyTitle(g),
            body: l10n.blockedEmptyBody(g),
          )
        else
          for (final student in state.students)
            BlockedStudentTile(
              student: student,
              isBusy: busyId == student.id,
              onUnblock: busyId == null ? () => onUnblock(student) : null,
            ),
      ],
    );
  }
}
