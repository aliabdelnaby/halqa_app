import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../notifications/widgets/notification_arrival_listener.dart';
import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_gradient_logo_mark.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/exchange_requests_repository.dart';
import '../viewmodel/exchange_requests_cubit.dart';
import '../viewmodel/exchange_requests_state.dart';
import '../widgets/exchange_requests_content.dart';
import '../widgets/reject_request_sheet.dart';

/// طلبات التبادل الواردة والمرسلة (من حسابي).
class ExchangeRequestsScreen extends StatelessWidget {
  const ExchangeRequestsScreen({
    super.key,
    this.initialTab = RequestsTab.incoming,
  });

  /// «المرسلة» عند الفتح من إشعار رفض طلب.
  final RequestsTab initialTab;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ExchangeRequestsCubit(context.read<ExchangeRequestsRepository>())
            ..selectTab(initialTab)
            ..load(),
      // طلب وارد أو رد على طلب مرسل يظهر والصفحة مفتوحة.
      child: NotificationArrivalListener(
        onArrival: (context) =>
            context.read<ExchangeRequestsCubit>().load(quiet: true),
        child: const _ExchangeRequestsView(),
      ),
    );
  }
}

class _ExchangeRequestsView extends StatelessWidget {
  const _ExchangeRequestsView();

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.account);

  Future<void> _reject(
    BuildContext context,
    String requestId,
    StudentGender gender,
  ) async {
    final cubit = context.read<ExchangeRequestsCubit>();
    final reason = await showRejectRequestSheet(context, gender: gender);
    if (reason != null) await cubit.reject(requestId, reason);
  }

  Future<void> _cancel(BuildContext context, String requestId) async {
    final cubit = context.read<ExchangeRequestsCubit>();
    final l10n = context.l10n;
    final confirmed = await showAppConfirmDialog(
      context,
      title: l10n.requestCancelConfirmTitle,
      body: l10n.requestCancelConfirmBody,
      cancelLabel: l10n.requestCancelKeep,
      confirmLabel: l10n.requestCancel,
    );
    if (confirmed) await cubit.cancel(requestId);
  }

  void _onReply(BuildContext context, ExchangeRequestsState state, String g) {
    final l10n = context.l10n;
    final message = switch (state.replyResult) {
      RequestReplyResult.accepted => l10n.requestAcceptedMessage,
      RequestReplyResult.rejected => l10n.requestRejectedMessage,
      RequestReplyResult.cancelled => l10n.requestCancelledMessage,
      RequestReplyResult.failed => l10n.requestReplyFailed(g),
      RequestReplyResult.conflict => l10n.requestAcceptConflict(g),
      RequestReplyResult.none => null,
    };
    if (message != null) showAppSnackBar(context, message);
    // عدّاد الواردة في حسابي والرئيسية يُقرأ من الحساب، فنحدّثه بعد الرد.
    if (state.replyResult
        case RequestReplyResult.accepted || RequestReplyResult.rejected) {
      context.read<AccountCubit>().load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<ExchangeRequestsCubit>();
    final state = context.watch<ExchangeRequestsCubit>().state;
    // الحساب محمّل فوق التبويبات؛ قبل وصوله نصوغ بالمذكر.
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return BlocListener<ExchangeRequestsCubit, ExchangeRequestsState>(
      listenWhen: (a, b) => a.busyRequestId != null && b.busyRequestId == null,
      listener: (context, state) => _onReply(context, state, gender.name),
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.exchangeRequestsTitle,
              subtitle: l10n.exchangeRequestsSubtitle(gender.name),
              centerTitle: false,
              onBack: () => _back(context),
              trailing: const AppGradientLogoMark(),
              bottom: AppSegmentedTabs(
                labels: [l10n.requestsTabIncoming, l10n.requestsTabSent],
                counts: [state.pendingIncomingCount, state.sent.length],
                selectedIndex: state.tab.index,
                onChanged: (i) => cubit.selectTab(RequestsTab.values[i]),
              ),
            ),

            Expanded(
              child: AppRefreshView(
                onRefresh: () =>
                    context.read<ExchangeRequestsCubit>().load(quiet: true),
                child: switch (state.status) {
                  LoadStatus.success => ExchangeRequestsContent(
                    state: state,
                    gender: gender,
                    onAccept: cubit.accept,
                    onReject: (id) => _reject(context, id, gender),
                    onCancel: (id) => _cancel(context, id),
                    onViewSessions: () => context.go(AppRoutes.accountSessions),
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
