import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../auth/data/auth_repository.dart';
import '../data/onboarding_repository.dart';
import '../viewmodel/splash_cubit.dart';
import '../viewmodel/splash_state.dart';
import '../widgets/splash_brand_text.dart';
import '../widgets/splash_dots.dart';
import '../widgets/splash_logo.dart';

/// شاشة البداية (ST-00): الشعار والنصوص في المنتصف، والنقاط في الأسفل.
/// بعد انتهاء المدة تنتقل للترحيب أول مرة، ثم لبوابة الدخول، أو للرئيسية مباشرة إن وُجدت جلسة محفوظة.
class SplashScreen extends StatelessWidget {
  // مسافة النقاط من أسفل الشاشة في Figma (خاصة بهذه الشاشة).
  static const double _dotsBottom = 40;

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SplashCubit(
        context.read<OnboardingRepository>(),
        context.read<AuthRepository>(),
      )..start(),
      child: BlocListener<SplashCubit, SplashDestination?>(
        listener: (context, destination) {
          // go يستبدل المكدّس، فلا يرجع زر الرجوع لشاشة البداية.
          switch (destination) {
            case SplashDestination.onboarding:
              context.go(AppRoutes.onboarding);
            case SplashDestination.authGateway:
              context.go(AppRoutes.authGateway);
            case SplashDestination.home:
              context.go(AppRoutes.home);
            case SplashDestination.registerProfile:
              context.go(AppRoutes.registerProfile);
            case SplashDestination.registerConsents:
              context.go(AppRoutes.registerConsents);
            case SplashDestination.admin:
              context.go(AppRoutes.adminHome);
            case null:
              break;
          }
        },
        child: const Scaffold(
          body: SafeArea(
            child: Stack(
              children: [
                // التمرير يحمي المحتوى في الهاتف بالعرض أو مع الخط المكبّر.
                Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SplashLogo(),
                        SizedBox(height: AppSpacing.lg),
                        SplashBrandText(),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: _dotsBottom),
                    child: SplashDots(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
