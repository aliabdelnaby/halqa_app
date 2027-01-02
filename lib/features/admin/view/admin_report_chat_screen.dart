import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../sessions/data/chat_media.dart';
import '../../sessions/viewmodel/voice_playback_cubit.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_report_chat_cubit.dart';
import '../viewmodel/admin_report_chat_state.dart';
import '../widgets/admin_report_chat_content.dart';

/// «محادثة البلاغ» فوق شريط التنقل: شات جلسات طرفي البلاغ للقراءة فقط.
class AdminReportChatScreen extends StatelessWidget {
  const AdminReportChatScreen({super.key, required this.reportId});

  final String reportId;

  @override
  Widget build(BuildContext context) {
    final media = context.read<ChatMedia>();
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AdminReportChatCubit(
            context.read<AdminRepository>(),
            media,
            reportId,
          )..load(),
        ),
        BlocProvider(create: (_) => VoicePlaybackCubit(media.createPlayer())),
      ],
      child: const _AdminReportChatView(),
    );
  }
}

class _AdminReportChatView extends StatelessWidget {
  const _AdminReportChatView();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AdminReportChatCubit>();
    final state = context.watch<AdminReportChatCubit>().state;
    return BlocListener<AdminReportChatCubit, AdminReportChatState>(
      listenWhen: (a, b) => a.noticeCount != b.noticeCount,
      listener: (context, state) => showAppSnackBar(
        context,
        state.notice == AdminChatNotice.noAppToOpen
            ? l10n.sessionChatNoAppToOpen
            : l10n.sessionChatFileUnavailable,
      ),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(title: l10n.adminChatTitle, onBack: context.pop),
            Expanded(
              child: switch (state.status) {
                LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                LoadStatus.success => AdminReportChatContent(
                  state: state,
                  onSelect: cubit.select,
                  onOpenFile: cubit.openFile,
                  onLoadMore: cubit.loadMore,
                  onRetryMore: cubit.retryMore,
                ),
                LoadStatus.loading => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}
