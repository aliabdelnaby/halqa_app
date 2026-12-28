import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../auth/model/registration_model.dart';
import '../../home/widgets/home_top_bar.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../../profile/viewmodel/account_state.dart';
import '../../skills/data/my_skills_repository.dart';
import '../data/matching_repository.dart';
import '../viewmodel/matches_cubit.dart';
import '../widgets/match_filter_sheet.dart';
import '../widgets/match_how_sheet.dart';
import '../widgets/matches_content.dart';
import '../../notifications/view/open_notifications.dart';

/// تبويب التطابقات: «التطابقات الذكية» مرتبة بالنسبة، مع التصفية والشرح.
class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MatchesCubit(
        context.read<MatchingRepository>(),
        context.read<MySkillsRepository>(),
      )..load(),
      child: const _MatchesView(),
    );
  }
}

class _MatchesView extends StatelessWidget {
  const _MatchesView();

  Future<void> _openFilter(BuildContext context, StudentGender gender) async {
    final cubit = context.read<MatchesCubit>();
    final filter = await showMatchFilterSheet(
      context,
      initial: cubit.state.filter,
      countOf: (f) => cubit.state.filteredBy(f).length,
      gender: gender,
    );
    if (filter != null && !cubit.isClosed) cubit.applyFilter(filter);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MatchesCubit>();
    final state = context.watch<MatchesCubit>().state;
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    final canFilter =
        state.status == LoadStatus.success &&
        state.hasSkills &&
        state.matches.isNotEmpty;
    // تغيّر مهارات الحساب (من «مهاراتي») يعيد حساب التطابقات.
    return BlocListener<AccountCubit, AccountState>(
      listenWhen: (a, b) => a.account != null && a.account != b.account,
      listener: (_, _) => cubit.load(),
      child: Scaffold(
        body: Column(
          children: [
            HomeTopBar(
              leadingActions: [
                if (canFilter)
                  AppIconCircleButton(
                    icon: Icons.tune,
                    tooltip: l10n.matchesFilterTooltip,
                    showBadge: state.filter.isActive,
                    onPressed: () => _openFilter(context, gender),
                  ),
              ],
              onNotifications: context.openNotifications,
              onAccount: () => context.go(AppRoutes.account),
            ),

            Expanded(
              child: AppRefreshView(
                onRefresh: () => cubit.load(quiet: true),
                child: MatchesContent(
                  state: state,
                  gender: gender,
                  onRetry: cubit.load,
                  onHowItWorks: () =>
                      showMatchHowSheet(context, gender: gender),
                  onGoToSkills: () => context.go(AppRoutes.skills),
                  onSelectType: cubit.selectType,
                  onFilter: () => _openFilter(context, gender),
                  onResetFilter: cubit.resetFilter,
                  onSelect: cubit.select,
                  onViewDetails: (id) {
                    cubit.select(id);
                    context.push(AppRoutes.matchDetails(id));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
