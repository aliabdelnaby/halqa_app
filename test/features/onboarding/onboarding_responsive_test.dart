import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/onboarding/view/onboarding_screen.dart';
import 'package:halqa_app/features/onboarding/view/splash_screen.dart';

import '../../helpers/responsive_test_helper.dart';

void main() {
  testResponsive(
    'splash',
    () => const SplashScreen(),
    // ننتظر انتهاء المدة حتى ينتقل ولا يبقى مؤقت معلّق.
    interact: (tester) => tester.pump(const Duration(seconds: 3)),
  );

  testResponsive(
    'onboarding',
    () => const OnboardingScreen(),
    // نمرّ على الصفحات الثلاث لأن نصوص كل صفحة مختلفة الطول.
    interact: (tester) async {
      for (var i = 0; i < 2; i++) {
        await tester.tap(find.byIcon(Icons.arrow_forward));
        await tester.pump(const Duration(seconds: 1));
      }
    },
  );

  testResponsive(
    'onboarding theme sheet',
    () => const OnboardingScreen(),
    // زر المظهر بجانب اللغة يفتح لوحة اختيار المظهر نفسها في الإعدادات.
    interact: (tester) async {
      await tester.tap(find.byIcon(Icons.brightness_auto_outlined));
      await tester.pumpAndSettle();
      // الوضع الحالي (حسب الجهاز) محدد في اللوحة.
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
    },
  );
}
