import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../moderation/data/moderation_repository.dart';
import '../../moderation/viewmodel/student_safety_cubit.dart';
import '../../moderation/widgets/student_safety_listener.dart';
import '../data/chat_media.dart';
import '../data/session_room_repository.dart';
import '../data/sessions_repository.dart';
import '../model/session_model.dart';
import '../viewmodel/session_chat_cubit.dart';
import '../viewmodel/session_chat_state.dart';
import '../viewmodel/voice_playback_cubit.dart';
import '../widgets/session_chat_content.dart';
import '../widgets/session_phase_rebuilder.dart';

/// شات الجلسة فوق شريط التنقل: نص وصوت وصور وملفات بين طرفي التبادل،
/// و«إنهاء الجلسة» يقود للتقييم.
class SessionChatScreen extends StatelessWidget {
  const SessionChatScreen({
    super.key,
    required this.sessionId,
    required this.gender,
  });

  final String sessionId;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final media = context.read<ChatMedia>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => SessionChatCubit(
            sessionId,
            context.read<SessionRoomRepository>(),
            media,
            sessionChanges: context.read<SessionsRepository>().changes,
          )..load(),
        ),
        BlocProvider(create: (_) => VoicePlaybackCubit(media.createPlayer())),
        BlocProvider(
          create: (context) =>
              StudentSafetyCubit(context.read<ModerationRepository>()),
        ),
      ],
      child: _SessionChatView(gender: gender),
    );
  }
}

class _SessionChatView extends StatelessWidget {
  const _SessionChatView({required this.gender});

  final StudentGender gender;

  void _close(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.accountSessions);

  static final _opensMinutes = SessionModel.writingOpensBefore.inMinutes;

  void _onNotice(BuildContext context, SessionChatState state) {
    final l10n = context.l10n;
    showAppSnackBar(context, switch (state.notice) {
      ChatNotice.fileTooLarge => l10n.sessionChatFileTooLarge,
      ChatNotice.micDenied => l10n.sessionChatMicDenied(gender.name),
      ChatNotice.fileUnavailable => l10n.sessionChatFileUnavailable,
      ChatNotice.noAppToOpen => l10n.sessionChatNoAppToOpen,
      ChatNotice.noShowReported => l10n.sessionChatNoShowDone,
      ChatNotice.noShowFailed => l10n.sessionChatNoShowFailed(gender.name),
      ChatNotice.contactBlocked => l10n.sessionChatContactBlocked,
      ChatNotice.earlyLimit => l10n.sessionChatEarlyLimit(_opensMinutes),
      ChatNotice.earlyTextOnly => l10n.sessionChatEarlyTextOnly(_opensMinutes),
      ChatNotice.sendFailed || null => l10n.sessionChatSendFailed,
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<SessionChatCubit>().state;
    return BlocListener<SessionChatCubit, SessionChatState>(
      listenWhen: (a, b) => a.noticeCount != b.noticeCount,
      listener: _onNotice,
      child: StudentSafetyListener(
        gender: gender,
        username: state.session?.peerUsername,
        // المحظور لا تُفتح محادثته، فنعود لجلساتي.
        onBlocked: () => context.go(AppRoutes.accountSessions),
        child: Scaffold(
          body: switch ((state.status, state.session)) {
            (LoadStatus.success, final session?) => SessionPhaseRebuilder(
              session: session,
              builder: (context) => SessionChatContent(
                state: state,
                session: session,
                gender: gender,
                onBack: () => _close(context),
              ),
            ),
            (final status, _) => Column(
              children: [
                AppTopBar(
                  title: context.l10n.sessionsTitle,
                  onBack: () => _close(context),
                ),
                Expanded(
                  child: status == LoadStatus.failure
                      ? AppErrorView(
                          onRetry: context.read<SessionChatCubit>().load,
                        )
                      : const AppLoadingView(),
                ),
              ],
            ),
          },
        ),
      ),
    );
  }
}
