import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/model/auth_session_status.dart';
import 'package:halqa_app/features/auth/viewmodel/login_cubit.dart';
import 'package:halqa_app/features/auth/viewmodel/login_state.dart';
import 'package:halqa_app/features/onboarding/data/local_onboarding_repository.dart';
import 'package:halqa_app/features/onboarding/viewmodel/splash_cubit.dart';
import 'package:halqa_app/features/onboarding/viewmodel/splash_state.dart';

/// مصادقة بجلسة محفوظة محددة، لتجربة الوجهات دون Supabase.
class _SessionAuth extends MockAuthRepository {
  const _SessionAuth(this.status) : super(delay: Duration.zero);

  final AuthSessionStatus status;

  @override
  Future<AuthSessionStatus> sessionStatus() async => status;
}

void main() {
  Future<SplashDestination?> destination(
    AuthSessionStatus status, {
    bool seenOnboarding = true,
  }) async {
    SharedPreferences.setMockInitialValues({'onboarding_seen': seenOnboarding});
    final prefs = await SharedPreferences.getInstance();
    final cubit = SplashCubit(
      LocalOnboardingRepository(prefs),
      _SessionAuth(status),
    );
    await cubit.start();
    final result = cubit.state;
    await cubit.close();
    return result;
  }

  group('وجهة شاشة البداية', () {
    test('بلا جلسة: الترحيب أول مرة ثم البوابة', () async {
      expect(
        await destination(AuthSessionStatus.signedOut, seenOnboarding: false),
        SplashDestination.onboarding,
      );
      expect(
        await destination(AuthSessionStatus.signedOut),
        SplashDestination.authGateway,
      );
    });

    test('جلسة مكتملة: الرئيسية مباشرة', () async {
      expect(
        await destination(AuthSessionStatus.signedIn, seenOnboarding: false),
        SplashDestination.home,
      );
    });

    test('المدير: واجهة المدير', () async {
      expect(
        await destination(AuthSessionStatus.admin),
        SplashDestination.admin,
      );
    });

    test('تسجيل لم يكتمل: يكمل من حيث توقف', () async {
      expect(
        await destination(AuthSessionStatus.needsProfile),
        SplashDestination.registerProfile,
      );
      expect(
        await destination(AuthSessionStatus.needsConsents),
        SplashDestination.registerConsents,
      );
    });
  });

  group('الدخول لحساب لم يكمل التسجيل', () {
    Future<LoginStatus> login(AuthSessionStatus status) async {
      final cubit = LoginCubit(_SessionAuth(status));
      await cubit.submit(identifier: 'khaled', password: 'secret123');
      final result = cubit.state.status;
      await cubit.close();
      return result;
    }

    test('يوجَّه للخطوة الناقصة أو للرئيسية', () async {
      expect(
        await login(AuthSessionStatus.needsProfile),
        LoginStatus.needsProfile,
      );
      expect(
        await login(AuthSessionStatus.needsConsents),
        LoginStatus.needsConsents,
      );
      expect(await login(AuthSessionStatus.signedIn), LoginStatus.success);
      expect(await login(AuthSessionStatus.admin), LoginStatus.admin);
      // الوهمي بلا جلسة محفوظة يدخل كالمكتمل.
      expect(await login(AuthSessionStatus.signedOut), LoginStatus.success);
    });
  });
}
