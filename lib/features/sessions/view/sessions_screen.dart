import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../notifications/widgets/notification_arrival_listener.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/sessions_repository.dart';
import '../viewmodel/sessions_cubit.dart';
import '../viewmodel/sessions_state.dart';
import '../model/session_model.dart';
import '../widgets/cancel_session_sheet.dart';
import '../widgets/sessions_content.dart';
import 'open_session_room.dart';

/// جلساتي: الجلسات القادمة والسابقة (من حسابي)، وإلغاء القادمة قبل موعدها.
class SessionsScreen extends StatelessWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SessionsCubit(context.read<SessionsRepository>())..load(),
      // إلغاء الزميل أو قبول طلب يغيّر الجلسات والصفحة مفتوحة.
      child: NotificationArrivalListener(
        onArrival: (context) => context.read<SessionsCubit>().load(quiet: true),
        child: const _SessionsView(),
      ),
    );
  }
}

class _SessionsView extends StatelessWidget {
  const _SessionsView();

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.account);

  Future<void> _cancel(
    BuildContext context,
    SessionModel session,
    StudentGender gender,
  ) async {
    final cubit = context.read<SessionsCubit>();
    final reason = await showCancelSessionSheet(context, gender: gender);
    if (reason != null) await cubit.cancel(session.id, reason);
  }

  void _onCancelled(BuildContext context, SessionsState state, String g) {
    final l10n = context.l10n;
    final message = switch (state.cancelResult) {
      SessionCancelResult.cancelled => l10n.sessionCancelledMessage,
      SessionCancelResult.failed => l10n.sessionCancelFailed(g),
      SessionCancelResult.none => null,
    };
    if (message != null) showAppSnackBar(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SessionsCubit>();
    final state = context.watch<SessionsCubit>().state;
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    final myName =
        context.select((AccountCubit c) => c.state.account?.displayName) ?? '';
    return BlocListener<SessionsCubit, SessionsState>(
      listenWhen: (a, b) => a.busySessionId != null && b.busySessionId == null,
      listener: (context, state) => _onCancelled(context, state, gender.name),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.sessionsTitle,
              onBack: () => _back(context),
              trailing: AppIconCircleButton(
                icon: Icons.swap_vert,
                tooltip: l10n.exchangeRequestsTitle,
                iconColor: Theme.of(context).colorScheme.primary,
                onPressed: () => context.go(AppRoutes.accountRequests),
              ),
            ),

            Expanded(
              child: AppRefreshView(
                onRefresh: () =>
                    context.read<SessionsCubit>().load(quiet: true),
                child: switch (state.status) {
                  LoadStatus.success => SessionsContent(
                    state: state,
                    myName: myName,
                    onTabChanged: cubit.selectTab,
                    onOpenChat: (s) => context.openSessionChat(s.id, gender),
                    onFinish: (s) => context.endSession(s, gender),
                    onCancel: (s) => _cancel(context, s, gender),
                  ),
                  LoadStatus.failure => AppErrorView(onRetry: cubit.load),
                  LoadStatus.loading => const AppLoadingView(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
