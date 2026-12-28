import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/profile/view/profile_edit_screen.dart';
import 'package:halqa_app/features/profile/widgets/profile_account_card.dart';
import 'package:halqa_app/features/profile/widgets/profile_public_card.dart';
import 'package:halqa_app/features/profile/widgets/profile_username_field.dart';
import 'package:halqa_app/shared/widgets/app_back_button.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

Finder _textField(Finder parent) =>
    find.descendant(of: parent, matching: find.byType(EditableText));

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
}

void main() {
  Widget screen() => const ProfileEditScreen(gender: StudentGender.male);

  testResponsive(
    'profile edit',
    screen,
    interact: (tester) => _scrollTo(tester, find.byType(ProfileAccountCard)),
  );

  // اسم مستخدم لطالب آخر: حدود حمراء ونص الخطأ والحفظ معطّل.
  testResponsive(
    'profile edit username taken',
    screen,
    interact: (tester) async {
      final field = _textField(find.byType(ProfileUsernameField));
      await _scrollTo(tester, field);
      await tester.enterText(field, 'omar_math');
      await tester.pump();
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump(const Duration(milliseconds: 500));
      await _scrollTo(tester, find.byType(ProfileUsernameField));
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    },
  );

  // الرجوع بعد تعديل الاسم يفتح «تجاهل التغييرات؟».
  testResponsive(
    'profile edit discard dialog',
    screen,
    interact: (tester) async {
      final firstName = _textField(find.byType(ProfilePublicCard)).first;
      await _scrollTo(tester, firstName);
      await tester.enterText(firstName, 'خالد2');
      await tester.pump();
      await tester.tap(find.byType(AppBackButton));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(Dialog), findsOneWidget);
    },
  );
}
