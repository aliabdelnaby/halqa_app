import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/data/auth_repository.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/view/change_email_screen.dart';
import 'package:halqa_app/features/auth/viewmodel/change_email_cubit.dart';
import 'package:halqa_app/features/auth/viewmodel/change_email_state.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

/// يرمي [error] عند طلب الرمز.
class _FailingAuth extends MockAuthRepository {
  const _FailingAuth(this.error) : super(delay: Duration.zero);

  final Object error;

  @override
  Future<void> requestEmailChange({
    required String currentPassword,
    required String newEmail,
  }) async => throw error;
}

void main() {
  testResponsive(
    'change email form',
    () => const ChangeEmailScreen(),
    interact: (tester) async {
      // الحقلان فارغان: تظهر الأخطاء تحتهما.
      final button = find.byType(AppPrimaryButton);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
    },
  );

  testResponsive(
    'change email code',
    () => const ChangeEmailScreen(),
    interact: (tester) async {
      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'new.student@example.com');
      await tester.enterText(fields.at(1), 'pass1234');
      final button = find.byType(AppPrimaryButton);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump(const Duration(seconds: 2));
      expect(find.textContaining('new.student@example.com'), findsOneWidget);
    },
  );

  group('ChangeEmailCubit', () {
    Future<ChangeEmailState> sendWith(AuthRepository repository) async {
      final cubit = ChangeEmailCubit(repository);
      await cubit.sendCode(
        currentPassword: 'pass1234',
        newEmail: ' New@Example.com ',
      );
      final state = cubit.state;
      await cubit.close();
      return state;
    }

    test('النجاح ينتقل لخطوة الرمز بالبريد مصغّراً', () async {
      final state = await sendWith(
        const MockAuthRepository(delay: Duration.zero),
      );
      expect(state.step, ChangeEmailStep.code);
      expect(state.newEmail, 'new@example.com');
    });

    test('لكل فشل رسالته وتبقى الخطوة الأولى', () async {
      final cases = {
        const InvalidCredentialsException(): ChangeEmailIssue.wrongPassword,
        const EmailUnavailableException(): ChangeEmailIssue.emailTaken,
        const EmailUnavailableException(isCurrent: true):
            ChangeEmailIssue.sameEmail,
        Exception('offline'): ChangeEmailIssue.failure,
      };
      for (final MapEntry(key: error, value: issue) in cases.entries) {
        final state = await sendWith(_FailingAuth(error));
        expect(state.issue, issue);
        expect(state.step, ChangeEmailStep.form);
        expect(state.isSending, isFalse);
      }
    });

    test('«تعديل البريد» يعيد النموذج', () async {
      final cubit = ChangeEmailCubit(
        const MockAuthRepository(delay: Duration.zero),
      );
      await cubit.sendCode(currentPassword: 'p', newEmail: 'a@b.co');
      cubit.editEmail();
      expect(cubit.state.step, ChangeEmailStep.form);
      expect(cubit.state.newEmail, 'a@b.co');
      await cubit.close();
    });
  });
}
