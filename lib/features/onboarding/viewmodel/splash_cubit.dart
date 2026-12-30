import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/data/auth_repository.dart';
import '../../auth/model/auth_session_status.dart';
import '../data/onboarding_repository.dart';
import 'splash_state.dart';

/// يدير مدة شاشة البداية ويقرر وجهتها بعدها: الجلسة المحفوظة أولاً،
/// ثم الترحيب أو البوابة.
class SplashCubit extends Cubit<SplashDestination?> {
  SplashCubit(this._onboardingRepository, this._authRepository) : super(null);

  final OnboardingRepository _onboardingRepository;
  final AuthRepository _authRepository;

  /// مدة ظهور شاشة البداية (قرار المنتج: ثانيتان ونصف).
  static const Duration duration = Duration(milliseconds: 2500);

  Future<void> start() async {
    // فحص الجلسة يجري أثناء المدة نفسها فلا يطيل الانتظار.
    final (_, session) = await (
      Future<void>.delayed(duration),
      _authRepository.sessionStatus(),
    ).wait;
    // قد تُغلق الشاشة قبل انتهاء الوقت.
    if (isClosed) return;
    emit(switch (session) {
      AuthSessionStatus.signedIn => SplashDestination.home,
      AuthSessionStatus.needsProfile => SplashDestination.registerProfile,
      AuthSessionStatus.needsConsents => SplashDestination.registerConsents,
      AuthSessionStatus.admin => SplashDestination.admin,
      // الموقوف خرج من جلسته، ويرى السبب حين يحاول الدخول.
      AuthSessionStatus.signedOut || AuthSessionStatus.suspended =>
        _onboardingRepository.hasSeenOnboarding()
            ? SplashDestination.authGateway
            : SplashDestination.onboarding,
    });
  }
}
