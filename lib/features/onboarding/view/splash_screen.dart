import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_spacing.dart';
import '../viewmodel/splash_cubit.dart';
import '../widgets/splash_brand_text.dart';
import '../widgets/splash_dots.dart';
import '../widgets/splash_logo.dart';

/// شاشة البداية (ST-00): الشعار والنصوص في المنتصف، والنقاط في الأسفل.
/// بعد انتهاء المدة تنتقل لصفحة الترحيب.
class SplashScreen extends StatelessWidget {
  // مسافة النقاط من أسفل الشاشة في Figma (خاصة بهذه الشاشة).
  static const double _dotsBottom = 40;

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashCubit()..start(),
      child: BlocListener<SplashCubit, bool>(
        listener: (context, done) {
          if (done) context.go(AppRoutes.onboarding);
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
