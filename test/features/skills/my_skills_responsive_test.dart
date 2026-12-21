import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/main_shell.dart';
import 'package:halqa_app/core/utils/l10n_extension.dart';
import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/profile/data/profile_repository.dart';
import 'package:halqa_app/features/profile/viewmodel/account_cubit.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/features/skills/data/my_skills_repository.dart';
import 'package:halqa_app/features/skills/view/my_skills_screen.dart';
import 'package:halqa_app/features/skills/view/skill_form_screen.dart';
import 'package:halqa_app/features/skills/data/mock_skill_subjects.dart';
import 'package:halqa_app/features/skills/widgets/my_skill_card.dart';
import 'package:halqa_app/features/skills/widgets/skill_delete_button.dart';
import 'package:halqa_app/features/skills/widgets/skill_subject_sheet.dart';
import 'package:halqa_app/features/skills/widgets/skill_subject_tile.dart';
import 'package:halqa_app/shared/widgets/app_bottom_nav_bar.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';
import 'package:halqa_app/shared/widgets/app_segmented_tabs.dart';

import '../../helpers/responsive_test_helper.dart';

/// تبويب مهاراتي داخل إطار يشبه هيكل التطبيق، ومع [empty] بلا مهارات.
class _SkillsFrame extends StatelessWidget {
  const _SkillsFrame({this.empty = false});

  final bool empty;

  @override
  Widget build(BuildContext context) {
    final screen = BlocProvider(
      create: (context) =>
          AccountCubit(context.read<ProfileRepository>())..load(),
      child: Scaffold(
        body: const MySkillsScreen(),
        bottomNavigationBar: AppBottomNavBar(
          destinations: MainShell.destinations(context.l10n),
          selectedIndex: 1,
          onSelected: (_) {},
        ),
      ),
    );
    if (!empty) return screen;
    return RepositoryProvider<MySkillsRepository>.value(
      value: MockMySkillsRepository(
        delay: Duration.zero,
        store: MockMySkillsStore(initial: const []),
      ),
      child: screen,
    );
  }
}

Future<void> _tapTab(WidgetTester tester, int index) async {
  await tester.tap(
    find
        .descendant(
          of: find.byType(AppSegmentedTabs),
          matching: find.byType(InkWell),
        )
        .at(index),
  );
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
}

void main() {
  testResponsive(
    'my skills teach',
    () => const _SkillsFrame(),
    interact: (tester) => _scrollTo(tester, find.byType(MySkillCard).last),
  );

  testResponsive(
    'my skills learn',
    () => const _SkillsFrame(),
    interact: (tester) => _tapTab(tester, 1),
  );

  testResponsive(
    'my skills empty',
    () => const _SkillsFrame(empty: true),
    interact: (tester) => _scrollTo(
      tester,
      find.widgetWithIcon(AppPrimaryButton, Icons.add).last,
    ),
  );

  testResponsive(
    'skill form add teach',
    () => const SkillFormScreen(gender: StudentGender.male),
    interact: (tester) async {
      // اختيار مستوى ثم النزول لزر الحفظ.
      await tester.tap(find.byType(InkWell).at(4));
      await tester.pump();
      await _scrollTo(tester, find.byType(AppPrimaryButton));
    },
  );

  testResponsive(
    'skill form add learn',
    () => const SkillFormScreen(gender: StudentGender.female),
    interact: (tester) async {
      await _tapTab(tester, 1);
      await _scrollTo(tester, find.byType(AppPrimaryButton));
    },
  );

  testResponsive(
    'skill form edit',
    () => const SkillFormScreen(
      gender: StudentGender.male,
      editSubjectId: 'physics',
    ),
    interact: (tester) => _scrollTo(tester, find.byType(SkillDeleteButton)),
  );

  testResponsive(
    'skill form edit custom',
    () => const SkillFormScreen(
      gender: StudentGender.female,
      editSubjectId: 'custom-python',
    ),
    interact: (tester) => _scrollTo(tester, find.byType(SkillDeleteButton)),
  );

  testResponsive(
    'skill subject sheet',
    () => Scaffold(
      body: SkillSubjectSheet(
        subjects: mockSkillSubjects,
        selected: 'physics',
        gender: StudentGender.male,
      ),
    ),
    interact: (tester) => _scrollTo(tester, find.byType(SkillSubjectTile).last),
  );
}
