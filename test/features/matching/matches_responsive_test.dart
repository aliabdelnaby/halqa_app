import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/main_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/matching/data/matching_repository.dart';
import 'package:halqa_app/features/matching/model/match_details_model.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/model/match_filter_model.dart';
import 'package:halqa_app/features/matching/model/match_overview_model.dart';
import 'package:halqa_app/features/matching/model/student_public_profile_model.dart';
import 'package:halqa_app/features/matching/view/matches_screen.dart';
import 'package:halqa_app/features/matching/widgets/match_filter_sheet.dart';
import 'package:halqa_app/features/matching/widgets/match_how_sheet.dart';
import 'package:halqa_app/features/matching/widgets/matches_message_card.dart';
import 'package:halqa_app/features/profile/data/profile_repository.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/features/skills/data/my_skills_repository.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

/// مستودع يفشل دائماً لحالة «تعذّر تحميل التطابقات».
class _FailingMatching implements MatchingRepository {
  @override
  Future<MatchOverviewModel> fetchOverview() async => throw StateError('x');

  @override
  Future<MatchDetailsModel> fetchMatchDetails(String id) async =>
      throw StateError('x');

  @override
  Future<StudentPublicProfileModel> fetchStudentProfile(String id) async =>
      throw StateError('x');

  @override
  Stream<void> get changes => const Stream.empty();
}

/// التطابقات داخل إطار التبويبات، مع مستودعات بديلة للحالات.
class _Frame extends StatelessWidget {
  const _Frame({this.matching, this.noSkills = false});

  final MatchingRepository? matching;
  final bool noSkills;

  @override
  Widget build(BuildContext context) {
    final page = BlocProvider(
      create: (context) =>
          AccountCubit(context.read<ProfileRepository>())..load(),
      child: Scaffold(
        body: const MatchesScreen(),
        bottomNavigationBar: AppBottomNavBar(
          destinations: MainShell.destinations(context.l10n),
          selectedIndex: 2,
          onSelected: (_) {},
        ),
      ),
    );
    if (matching == null && !noSkills) return page;
    return MultiRepositoryProvider(
      providers: [
        if (matching case final m?)
          RepositoryProvider<MatchingRepository>.value(value: m),
        if (noSkills)
          RepositoryProvider<MySkillsRepository>.value(
            value: MockMySkillsRepository(
              delay: Duration.zero,
              store: MockMySkillsStore(initial: const []),
            ),
          ),
      ],
      child: page,
    );
  }
}

/// اللوحة داخل صفحة بدل فتحها، حتى يُفحص تجاوزها على كل المقاسات.
Widget _sheet(Widget child) => Scaffold(body: SafeArea(child: child));

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
}

void main() {
  testResponsive(
    'matches empty',
    () => const _Frame(
      matching: MockMatchingRepository(delay: Duration.zero, suggestions: []),
    ),
    interact: (tester) => _scrollTo(tester, find.byType(MatchesMessageCard)),
  );

  testResponsive(
    'matches no skills',
    () => const _Frame(noSkills: true),
    interact: (tester) => _scrollTo(tester, find.byType(AppPrimaryButton)),
  );

  testResponsive(
    'matches error',
    () => _Frame(matching: _FailingMatching()),
    interact: (tester) => _scrollTo(tester, find.byType(AppPrimaryButton)),
  );

  testResponsive(
    'match how sheet',
    () => _sheet(
      const SingleChildScrollView(
        child: MatchHowSheet(gender: StudentGender.female),
      ),
    ),
  );

  testResponsive(
    'match filter sheet',
    () => _sheet(
      MatchFilterSheet(
        initial: const MatchFilterModel(minScore: 70),
        countOf: (_) => 3,
        gender: StudentGender.male,
      ),
    ),
    interact: (tester) => _scrollTo(tester, find.byType(Slider)),
  );
}
