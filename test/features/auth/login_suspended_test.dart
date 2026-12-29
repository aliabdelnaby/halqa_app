import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/model/auth_session_status.dart';
import 'package:halqa_app/features/auth/viewmodel/login_cubit.dart';
import 'package:halqa_app/features/auth/viewmodel/login_state.dart';

/// كلمة المرور صحيحة، لكن الخادم يجد الحساب موقوفاً بعد الدخول.
class _SuspendedAuth extends MockAuthRepository {
  const _SuspendedAuth() : super(delay: Duration.zero);

  @override
  Future<AuthSessionStatus> sessionStatus() async =>
      AuthSessionStatus.suspended;
}

void main() {
  test('الحساب الموقوف لا يدخل ويظهر سببه', () async {
    final cubit = LoginCubit(const _SuspendedAuth());
    await cubit.submit(identifier: 'khalid', password: 'pass1234');
    expect(cubit.state.status, LoginStatus.suspended);
    await cubit.close();
  });
}
