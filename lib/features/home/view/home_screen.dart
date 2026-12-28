import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_error_view.dart';
import '../../../shared/widgets/app_loading_view.dart';
import '../../matching/data/matching_repository.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../viewmodel/home_cubit.dart';
import '../widgets/home_content.dart';
import '../widgets/home_top_bar.dart';
import '../../notifications/view/open_notifications.dart';

/// الرئيسية: ترحيب بالطالب، وفرص التبادل، والزملاء المقترحون.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeCubit(context.read<MatchingRepository>())..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  void _retry(BuildContext context) {
    context.read<AccountCubit>().load();
    context.read<HomeCubit>().load();
  }

  /// السحب يحدّث الحساب (الأرقام وعدّاد الطلبات) والمقترحين معاً.
  Future<bool> _refresh(BuildContext context) async {
    final (account, home) = await (
      context.read<AccountCubit>().load(quiet: true),
      context.read<HomeCubit>().load(quiet: true),
    ).wait;
    return account && home;
  }

  @override
  Widget build(BuildContext context) {
    final account = context.watch<AccountCubit>().state;
    final home = context.watch<HomeCubit>().state;
    final student = account.account;
    final overview = home.overview;
    final failed =
        account.status == LoadStatus.failure ||
        home.status == LoadStatus.failure;
    return Scaffold(
      body: Column(
        children: [
          HomeTopBar(
            onNotifications: context.openNotifications,
            onAccount: () => context.go(AppRoutes.account),
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () => _refresh(context),
              child: switch ((student, overview)) {
                _ when failed => AppErrorView(onRetry: () => _retry(context)),
                (final s?, final o?) => HomeContent(
                  account: s,
                  overview: o,
                  selectedSuggestionId: home.selectedSuggestionId,
                  onSelectSuggestion: context
                      .read<HomeCubit>()
                      .selectSuggestion,
                  onDiscover: () => context.go(AppRoutes.matches),
                  onViewDetails: (id) {
                    context.read<HomeCubit>().selectSuggestion(id);
                    context.push(AppRoutes.matchDetails(id));
                  },
                ),
                _ => const AppLoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}
