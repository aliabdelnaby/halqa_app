import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/model/blocked_student_model.dart';
import '../../moderation/viewmodel/student_safety_cubit.dart';
import '../../moderation/widgets/block_student_sheet.dart';
import '../../moderation/widgets/report_student_sheet.dart';
import '../model/session_model.dart';
import '../viewmodel/session_chat_cubit.dart';

/// زر ⋮ في رأس الشات: «عرض الملف العام» و«إبلاغ» و«حظر»، و«زميلي لم
/// يحضر» بعد بداية الجلسة. يحتاج [StudentSafetyCubit] و[SessionChatCubit].
class ChatActionsMenu extends StatelessWidget {
  const ChatActionsMenu({
    super.key,
    required this.session,
    required this.gender,
    required this.onViewProfile,
  });

  final SessionModel session;
  final StudentGender gender;
  final VoidCallback onViewProfile;

  Future<void> _report(BuildContext context) async {
    final cubit = context.read<StudentSafetyCubit>();
    final report = await showReportStudentSheet(context, gender: gender);
    if (report != null && !cubit.isClosed) cubit.report(session.peerId, report);
  }

  Future<void> _block(BuildContext context) async {
    final cubit = context.read<StudentSafetyCubit>();
    final student = BlockedStudentModel(
      id: session.peerId,
      username: session.peerUsername,
      displayName: session.peerName,
    );
    final confirmed = await showBlockStudentSheet(
      context,
      gender: gender,
      username: session.peerUsername,
    );
    if (confirmed && !cubit.isClosed) cubit.block(student);
  }

  // المهلة وعدم كتابة الزميل يُفحصان لحظة الضغط لا لحظة البناء.
  Future<void> _reportNoShow(BuildContext context) async {
    final l10n = context.l10n;
    final g = gender.name;
    final cubit = context.read<SessionChatCubit>();
    if (!cubit.state.canReportNoShowAt(DateTime.now())) {
      showAppSnackBar(context, l10n.sessionChatNoShowNotYet(g));
      return;
    }
    final confirmed = await showAppConfirmDialog(
      context,
      title: l10n.sessionChatNoShowConfirmTitle,
      body: l10n.sessionChatNoShowConfirmBody(g),
      cancelLabel: l10n.sessionChatNoShowWait(g),
      confirmLabel: l10n.sessionChatNoShowConfirm,
    );
    if (confirmed && !cubit.isClosed) await cubit.reportNoShow();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final live = session.phaseAt(DateTime.now()) == SessionRoomPhase.live;
    final colors = Theme.of(context).colorScheme;
    return MenuAnchor(
      menuChildren: [
        if (live)
          MenuItemButton(
            leadingIcon: const Icon(Icons.person_off_outlined),
            onPressed: () => _reportNoShow(context),
            child: Text(l10n.sessionChatNoShow(gender.name)),
          ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.person_outline),
          onPressed: onViewProfile,
          child: Text(l10n.sessionChatViewProfile),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.outlined_flag),
          onPressed: () => _report(context),
          child: Text(l10n.sessionChatReport),
        ),
        MenuItemButton(
          leadingIcon: Icon(Icons.block, color: colors.error),
          onPressed: () => _block(context),
          child: Text(
            l10n.studentBlockAction,
            style: TextStyle(color: colors.error),
          ),
        ),
      ],
      builder: (context, controller, _) => AppIconCircleButton(
        icon: Icons.more_vert,
        tooltip: l10n.matchDetailsMoreTooltip,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
      ),
    );
  }
}
