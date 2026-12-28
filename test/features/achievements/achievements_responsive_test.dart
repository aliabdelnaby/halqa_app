import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/main_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/achievements/data/achievements_repository.dart';
import 'package:halqa_app/features/achievements/data/mock_achievements_repository.dart';
import 'package:halqa_app/features/achievements/model/achievements_model.dart';
import 'package:halqa_app/features/achievements/view/achievements_screen.dart';
import 'package:halqa_app/features/achievements/view/badges_points_screen.dart';
import 'package:halqa_app/features/achievements/widgets/completed_exchange_tile.dart';
import 'package:halqa_app/features/achievements/widgets/monthly_goal_sheet.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/profile/data/profile_repository.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';

import '../../helpers/responsive_test_helper.dart';

/// مستودع يفشل دائماً، لحالة «تعذّر تحميل الإنجازات».
class _FailingAchievements implements AchievementsRepository {
  @override
  Future<AchievementsModel> fetchAchievements() async => throw Exception();

  @override
  Future<void> updateMonthlyGoal(int? goal) async => throw Exception();

  @override
  Stream<void> get changes => const Stream.empty();
}

/// صفحة داخل إطار التبويبات مع حساب محمّل، ومستودع إنجازات بديل اختياري.
Widget _inShell(Widget screen, {AchievementsRepository? repository}) {
  final page = BlocProvider(
    create: (context) =>
        AccountCubit(context.read<ProfileRepository>())..load(),
    child: Builder(
      builder: (context) => Scaffold(
        body: screen,
        bottomNavigationBar: AppBottomNavBar(
          destinations: MainShell.destinations(context.l10n),
          selectedIndex: 3,
          onSelected: (_) {},
        ),
      ),
    ),
  );
  if (repository == null) return page;
  return RepositoryProvider<AchievementsRepository>.value(
    value: repository,
    child: page,
  );
}

final _empty = MockAchievementsRepository(delay: Duration.zero, exchanges: []);

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder.last);
  await tester.pump();
}

void main() {
  testResponsive(
    'achievements filled',
    () => _inShell(const AchievementsScreen()),
    interact: (tester) => _scrollTo(tester, find.byType(CompletedExchangeTile)),
  );

  testResponsive(
    'achievements empty',
    () => _inShell(const AchievementsScreen(), repository: _empty),
  );

  testResponsive(
    'achievements error',
    () => _inShell(
      const AchievementsScreen(),
      repository: _FailingAchievements(),
    ),
  );

  testResponsive('badges tab', () => _inShell(const BadgesPointsScreen()));

  testResponsive(
    'points log',
    () => _inShell(const BadgesPointsScreen(initialPoints: true)),
  );

  testResponsive(
    'points empty',
    () => _inShell(
      const BadgesPointsScreen(initialPoints: true),
      repository: _empty,
    ),
  );

  testResponsive(
    'monthly goal sheet',
    () => const Scaffold(
      body: SafeArea(
        child: MonthlyGoalSheet(current: 5, gender: StudentGender.male),
      ),
    ),
  );
}
