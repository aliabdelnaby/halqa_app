import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/onboarding_repository.dart';
import 'splash_state.dart';

/// يدير مدة شاشة البداية ويقرر وجهتها بعدها.
class SplashCubit extends Cubit<SplashDestination?> {
  SplashCubit(this._onboardingRepository) : super(null);

  final OnboardingRepository _onboardingRepository;

  /// مدة ظهور شاشة البداية (قرار المنتج: ثانيتان ونصف).
  static const Duration duration = Duration(milliseconds: 2500);

  Future<void> start() async {
    await Future<void>.delayed(duration);
    // قد تُغلق الشاشة قبل انتهاء الوقت.
    if (isClosed) return;
    emit(
      _onboardingRepository.hasSeenOnboarding()
          ? SplashDestination.authGateway
          : SplashDestination.onboarding,
    );
  }
}
