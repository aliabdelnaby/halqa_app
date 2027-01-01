import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/viewmodel/student_safety_cubit.dart';
import '../../moderation/widgets/report_student_sheet.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import '../view/open_session_room.dart';
import '../viewmodel/session_chat_cubit.dart';
import '../viewmodel/session_chat_state.dart';
import 'chat_actions_menu.dart';
import 'chat_attachment_sheet.dart';
import 'chat_bottom_bar.dart';
import 'chat_composer.dart';
import 'chat_early_note.dart';
import 'chat_message_actions_sheet.dart';
import 'chat_message_list.dart';
import 'chat_recording_bar.dart';
import 'chat_top_bar.dart';
import 'chat_upcoming_banner.dart';

/// الشات بعد التحميل: الرأس، وشريط ما قبل الموعد، والرسائل، والشريط
/// السفلي حسب المرحلة (حقل، أو تسجيل، أو مغلق).
class SessionChatContent extends StatelessWidget {
  const SessionChatContent({
    super.key,
    required this.state,
    required this.session,
    required this.gender,
    required this.onBack,
  });

  final SessionChatState state;
  final SessionModel session;
  final StudentGender gender;
  final VoidCallback onBack;

  Future<void> _onLongPress(BuildContext context, ChatMessageModel m) async {
    final safety = context.read<StudentSafetyCubit>();
    final copied = context.l10n.sessionChatCopied;
    final action = await showChatMessageActionsSheet(
      context,
      canCopy: m.kind == ChatMessageKind.text,
      canReport: !m.isMine,
    );
    if (!context.mounted) return;
    switch (action) {
      case ChatMessageAction.copy:
        await Clipboard.setData(ClipboardData(text: m.text));
        if (context.mounted) showAppSnackBar(context, copied);
      case ChatMessageAction.report:
        final report = await showReportStudentSheet(context, gender: gender);
        if (report != null && !safety.isClosed) {
          safety.report(session.peerId, report);
        }
      case null:
    }
  }

  Future<void> _attach(BuildContext context) async {
    final cubit = context.read<SessionChatCubit>();
    final source = await showChatAttachmentSheet(context, gender: gender);
    if (source != null) await cubit.sendAttachment(source);
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SessionChatCubit>();
    final now = DateTime.now();
    final phase = session.phaseAt(now);
    // قبل فتح الكتابة: نص فقط بحد الرسائل، ثم سطر الموعد بدل الحقل.
    final earlyLeft = state.earlyMessagesLeftAt(now);
    return Column(
      children: [
        ChatTopBar(
          session: session,
          phase: phase,
          onBack: onBack,
          onEnd: () => context.endSession(session, gender),
          menu: ChatActionsMenu(
            session: session,
            gender: gender,
            onViewProfile: () =>
                context.go(AppRoutes.studentProfile(session.peerId)),
          ),
        ),
        if (phase == SessionRoomPhase.upcoming)
          ChatUpcomingBanner(session: session),
        Expanded(
          child: ChatMessageList(
            session: session,
            messages: state.messages,
            gender: gender,
            onLongPress: (m) => _onLongPress(context, m),
            onOpenFile: cubit.openFile,
            hasOlder: state.hasOlder,
            loadingOlder: state.loadingOlder,
            olderFailed: state.olderFailed,
            onLoadOlder: cubit.loadOlder,
          ),
        ),
        ChatBottomBar(
          cancelled: session.status == SessionStatus.cancelled,
          child: switch ((phase, state.recordingSince)) {
            (SessionRoomPhase.closed, _) => null,
            (_, final since?) => ChatRecordingBar(
              since: since,
              onCancel: cubit.cancelRecording,
              onSend: cubit.finishRecording,
            ),
            _ when earlyLeft == 0 => const ChatEarlyNote(left: 0),
            _ when earlyLeft != null => Column(
              spacing: AppSpacing.sm,
              children: [
                ChatEarlyNote(left: earlyLeft),
                ChatComposer(
                  enabled: !state.isSending,
                  onSendText: cubit.sendText,
                  canSend: cubit.acceptsText,
                ),
              ],
            ),
            _ => ChatComposer(
              enabled: !state.isSending,
              onSendText: cubit.sendText,
              canSend: cubit.acceptsText,
              onAttach: () => _attach(context),
              onRecord: cubit.startRecording,
            ),
          },
        ),
      ],
    );
  }
}
