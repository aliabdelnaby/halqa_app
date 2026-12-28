import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/settings/data/mock_account_preferences_repository.dart';
import 'package:halqa_app/features/settings/viewmodel/account_settings_cubit.dart';

/// مصادقة يفشل فيها الحذف، لاختبار بقاء الطالب في الصفحة.
class _FailingDeleteAuth extends MockAuthRepository {
  const _FailingDeleteAuth() : super(delay: Duration.zero);

  @override
  Future<void> deleteAccount() async => throw Exception('network');
}

void main() {
  AccountSettingsCubit build(MockAuthRepository auth) =>
      AccountSettingsCubit(MockAccountPreferencesRepository(), auth);

  group('حذف الحساب', () {
    test('النجاح ينهي الجلسة فتنتقل الصفحة للبوابة', () async {
      final cubit = build(const MockAuthRepository(delay: Duration.zero));
      final pending = cubit.deleteAccount();
      expect(cubit.state.isDeletingAccount, isTrue);
      await pending;
      expect(cubit.state.isSignedOut, isTrue);
      expect(cubit.state.deleteFailed, isFalse);
      await cubit.close();
    });

    test('الفشل يبقي الطالب في الصفحة ويُظهر رسالة', () async {
      final cubit = build(const _FailingDeleteAuth());
      await cubit.deleteAccount();
      expect(cubit.state.isSignedOut, isFalse);
      expect(cubit.state.isDeletingAccount, isFalse);
      expect(cubit.state.deleteFailed, isTrue);
      await cubit.close();
    });
  });
}
