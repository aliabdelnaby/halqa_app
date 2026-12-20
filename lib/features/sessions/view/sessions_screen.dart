import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/sessions_repository.dart';
import '../viewmodel/sessions_cubit.dart';
import '../widgets/sessions_content.dart';

/// جلساتي: الجلسات القادمة والسابقة (من حسابي).
class SessionsScreen extends StatelessWidget {
  const SessionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SessionsCubit(context.read<SessionsRepository>())..load(),
      child: const _SessionsView(),
    );
  }
}

class _SessionsView extends StatelessWidget {
  const _SessionsView();

  void _back(BuildContext context) =>
      context.canPop() ? context.pop() : context.go(AppRoutes.account);

  // TODO(sessions): غرفة الجلسة والتقييم مؤجلان حتى يُعتمد تصميمهما.
  void _comingSoon(BuildContext context) =>
      showAppSnackBar(context, context.l10n.comingSoon);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<SessionsCubit>();
    final state = context.watch<SessionsCubit>().state;
    final myName =
        context.select((AccountCubit c) => c.state.account?.displayName) ?? '';
    return Scaffold(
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
            child: switch (state.status) {
              LoadStatus.success => SessionsContent(
                state: state,
                myName: myName,
                onTabChanged: cubit.selectTab,
                onComingSoon: () => _comingSoon(context),
              ),
              LoadStatus.failure => AppErrorView(onRetry: cubit.load),
              LoadStatus.loading => const AppLoadingView(),
            },
          ),
        ],
      ),
    );
  }
}
