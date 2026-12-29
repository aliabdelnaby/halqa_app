import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/auth/data/auth_repository.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/view/change_password_screen.dart';
import 'package:halqa_app/features/auth/viewmodel/auth_request_status.dart';
import 'package:halqa_app/features/auth/viewmodel/change_password_cubit.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

/// يرفض كلمة المرور الحالية دائماً، أو يفشل كأن الشبكة انقطعت.
class _RejectingAuth extends MockAuthRepository {
  const _RejectingAuth({this.offline = false}) : super(delay: Duration.zero);

  final bool offline;

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async => throw offline
      ? Exception('offline')
      : const InvalidCredentialsException();
}

void main() {
  testResponsive(
    'change password',
    () => const ChangePasswordScreen(),
    interact: (tester) async {
      // الحقول فارغة: تظهر الأخطاء تحت الثلاثة.
      final button = find.byType(AppPrimaryButton);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();
    },
  );

  group('ChangePasswordCubit', () {
    Future<AuthRequestStatus> submitWith(AuthRepository repository) async {
      final cubit = ChangePasswordCubit(repository);
      await cubit.submit(currentPassword: 'old12345', newPassword: 'new12345');
      final status = cubit.state.status;
      await cubit.close();
      return status;
    }

    test('النجاح', () async {
      expect(
        await submitWith(const MockAuthRepository(delay: Duration.zero)),
        AuthRequestStatus.success,
      );
    });

    test('الحالية الخاطئة تختلف عن فشل الشبكة', () async {
      expect(
        await submitWith(const _RejectingAuth()),
        AuthRequestStatus.invalid,
      );
      expect(
        await submitWith(const _RejectingAuth(offline: true)),
        AuthRequestStatus.failure,
      );
    });

    test('إظهار الحقول كل منها وحده', () {
      final cubit = ChangePasswordCubit(
        const MockAuthRepository(delay: Duration.zero),
      )..toggleCurrentVisibility();
      expect(cubit.state.isCurrentVisible, isTrue);
      expect(cubit.state.isPasswordVisible, isFalse);
      expect(cubit.state.isConfirmVisible, isFalse);
      cubit.close();
    });
  });
}
