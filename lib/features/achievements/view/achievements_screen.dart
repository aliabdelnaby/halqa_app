import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_refresh_view.dart';
import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../../home/widgets/home_top_bar.dart';
import '../../profile/viewmodel/account_cubit.dart';
import '../data/achievements_repository.dart';
import '../viewmodel/achievements_cubit.dart';
import '../widgets/achievements_content.dart';
import '../widgets/monthly_goal_sheet.dart';
import '../../notifications/view/open_notifications.dart';

/// تبويب إنجازاتي: النقاط والتقييم والأرقام، والهدف الشهري، والمهارات،
/// والأوسمة، وسجل التبادلات المكتملة.
class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AchievementsCubit(context.read<AchievementsRepository>())..load(),
      child: const _AchievementsView(),
    );
  }
}

class _AchievementsView extends StatelessWidget {
  const _AchievementsView();

  Future<void> _editGoal(BuildContext context, StudentGender gender) async {
    final l10n = context.l10n;
    final cubit = context.read<AchievementsCubit>();
    final choice = await showMonthlyGoalSheet(
      context,
      current: cubit.state.achievements?.monthlyGoal,
      gender: gender,
    );
    if (choice == null || cubit.isClosed) return;
    final saved = await cubit.setMonthlyGoal(choice.goal);
    if (!context.mounted) return;
    showAppSnackBar(
      context,
      !saved
          ? l10n.monthlyGoalFailed
          : choice.goal == null
          ? l10n.monthlyGoalRemoved
          : l10n.monthlyGoalSaved,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<AchievementsCubit>();
    final state = context.watch<AchievementsCubit>().state;
    final gender =
        context.select((AccountCubit c) => c.state.account?.gender) ??
        StudentGender.male;
    return Scaffold(
      body: Column(
        children: [
          HomeTopBar(
            leadingActions: [
              AppIconCircleButton(
                icon: Icons.calendar_month,
                tooltip: l10n.sessionsTitle,
                iconColor: Theme.of(context).colorScheme.primary,
                onPressed: () => context.push(AppRoutes.accountSessions),
              ),
            ],
            onNotifications: context.openNotifications,
            onAccount: () => context.go(AppRoutes.account),
          ),

          Expanded(
            child: AppRefreshView(
              onRefresh: () => cubit.load(quiet: true),
              child: AchievementsContent(
                state: state,
                gender: gender,
                onRetry: cubit.load,
                onPoints: () =>
                    context.push(AppRoutes.achievementsBadges(points: true)),
                onEditGoal: () => _editGoal(context, gender),
                onAllBadges: () => context.push(AppRoutes.achievementsBadges()),
                onGoToMatches: () => context.go(AppRoutes.matches),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
