import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/main_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/matching/data/matching_repository.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/view/match_details_screen.dart';
import 'package:halqa_app/features/matching/widgets/match_details_footer.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_store.dart';
import 'package:halqa_app/features/moderation/data/moderation_repository.dart';
import 'package:halqa_app/features/moderation/model/blocked_student_model.dart';
import 'package:halqa_app/features/moderation/model/student_report_model.dart';
import 'package:halqa_app/features/moderation/view/blocked_students_screen.dart';
import 'package:halqa_app/features/moderation/widgets/block_student_sheet.dart';
import 'package:halqa_app/features/moderation/widgets/blocked_student_tile.dart';
import 'package:halqa_app/features/moderation/widgets/report_student_sheet.dart';
import 'package:halqa_app/features/profile/data/profile_repository.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

/// صفحة داخل إطار التبويبات (الشريط ظاهر) مع حساب محمّل.
Widget _inShell(
  Widget screen, {
  List<RepositoryProvider> overrides = const [],
}) {
  final page = BlocProvider(
    create: (context) =>
        AccountCubit(context.read<ProfileRepository>())..load(),
    child: Builder(
      builder: (context) => Scaffold(
        body: screen,
        bottomNavigationBar: AppBottomNavBar(
          destinations: MainShell.destinations(context.l10n),
          selectedIndex: 2,
          onSelected: (_) {},
        ),
      ),
    ),
  );
  if (overrides.isEmpty) return page;
  return MultiRepositoryProvider(providers: overrides, child: page);
}

/// مستودع لا يجد الطالب، لحالة «تعذّر تحميل التفاصيل».
const _missing = MockMatchingRepository(delay: Duration.zero, suggestions: []);

/// اللوحة داخل صفحة بدل فتحها، حتى يُفحص تجاوزها على كل المقاسات.
Widget _sheet(Widget child) => Scaffold(body: SafeArea(child: child));

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder.first);
  await tester.pump();
}

void main() {
  testResponsive(
    'match details mutual',
    () => _inShell(const MatchDetailsScreen(studentId: 'mock-1')),
    interact: (tester) =>
        _scrollTo(tester, find.byType(LinearProgressIndicator).last),
  );

  testResponsive(
    'match details one-way',
    () => _inShell(const MatchDetailsScreen(studentId: 'mock-2')),
    interact: (tester) => _scrollTo(tester, find.byType(MatchDetailsFooter)),
  );

  testResponsive(
    'match details error',
    () => _inShell(
      const MatchDetailsScreen(studentId: 'mock-1'),
      overrides: [
        RepositoryProvider<MatchingRepository>.value(value: _missing),
      ],
    ),
    interact: (tester) => _scrollTo(tester, find.byType(AppPrimaryButton)),
  );

  testResponsive(
    'report student sheet (other)',
    () => _sheet(const ReportStudentSheet(gender: StudentGender.female)),
    interact: (tester) async {
      final other = find.byType(RadioListTile<ReportReason>).last;
      await tester.ensureVisible(other);
      await tester.tap(other);
      await tester.pump();
      await _scrollTo(tester, find.byType(FilledButton));
    },
  );

  testResponsive(
    'block student sheet',
    () => _sheet(
      const BlockStudentSheet(
        gender: StudentGender.male,
        username: 'abdulrahman_eng',
      ),
    ),
  );

  testResponsive(
    'blocked students empty',
    () => _inShell(const BlockedStudentsScreen()),
  );

  testResponsive(
    'blocked students list',
    () => _inShell(
      const BlockedStudentsScreen(),
      overrides: [
        RepositoryProvider<ModerationRepository>.value(
          value: MockModerationRepository(
            delay: Duration.zero,
            store: MockModerationStore()
              ..block(
                const BlockedStudentModel(
                  id: 'mock-2',
                  username: 'abdulrahman_eng',
                  displayName: 'عبدالرحمن القحطاني',
                ),
              )
              ..block(
                const BlockedStudentModel(
                  id: 'mock-1',
                  username: 'fahad_design',
                  displayName: 'فهد العتيبي',
                ),
              ),
          ),
        ),
      ],
    ),
    interact: (tester) =>
        _scrollTo(tester, find.byType(BlockedStudentTile).last),
  );
}
