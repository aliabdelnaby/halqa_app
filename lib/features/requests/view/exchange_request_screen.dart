import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_gradient_logo_mark.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/exchange_requests_repository.dart';
import '../viewmodel/exchange_request_cubit.dart';
import '../viewmodel/exchange_request_state.dart';
import '../widgets/exchange_request_content.dart';

/// إرسال طلب تبادل لزميل: المهارتان والموعد والرسالة.
class ExchangeRequestScreen extends StatelessWidget {
  const ExchangeRequestScreen({super.key, required this.peerId});

  final String peerId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ExchangeRequestCubit(
        context.read<ExchangeRequestsRepository>(),
        peerId,
      )..load(),
      child: const _ExchangeRequestView(),
    );
  }
}

class _ExchangeRequestView extends StatelessWidget {
  const _ExchangeRequestView();

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.matches);

  void _onSubmit(BuildContext context, ExchangeRequestState state) {
    final l10n = context.l10n;
    final g =
        (context.read<AccountCubit>().state.account?.gender ??
                StudentGender.male)
            .name;
    if (state.submitStatus == SubmitStatus.success) {
      // TODO(requests): لا صفحة نجاح في التصميم بعد؛ نعرض رسالة ونرجع.
      showAppSnackBar(context, l10n.exchangeRequestSent);
      _back(context);
    } else if (switch (state.submitStatus) {
          SubmitStatus.failure => l10n.exchangeRequestFailed,
          SubmitStatus.duplicate => l10n.exchangeRequestDuplicate(g),
          SubmitStatus.conflict => l10n.exchangeRequestConflict(g),
          _ => null,
        }
        case final message?) {
      showAppSnackBar(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = context.watch<ExchangeRequestCubit>().state;
    // الحساب محمّل فوق التبويبات؛ قبل وصوله نصوغ بالمذكر.
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return BlocListener<ExchangeRequestCubit, ExchangeRequestState>(
      listenWhen: (a, b) => a.submitStatus != b.submitStatus,
      listener: _onSubmit,
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(
              title: l10n.sendExchangeRequest,
              subtitle: l10n.exchangeRequestSubtitle(gender.name),
              centerTitle: false,
              onBack: () => _back(context),
              trailing: const AppGradientLogoMark(),
            ),
            Expanded(
              child: switch (state.options) {
                _ when state.status == LoadStatus.failure => AppErrorView(
                  onRetry: context.read<ExchangeRequestCubit>().load,
                ),
                final options? when state.status == LoadStatus.success =>
                  ExchangeRequestContent(options: options, gender: gender),
                _ => const AppLoadingView(),
              },
            ),
          ],
        ),
      ),
    );
  }
}
