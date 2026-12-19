import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/view/login_screen.dart';

import '../../helpers/responsive_test_helper.dart';

void main() {
  testResponsive(
    'login',
    () => const LoginScreen(),
    // الضغط على الدخول والحقول فارغة يُظهر رسائل الخطأ، فنتأكد أنها لا تكسر التخطيط.
    interact: (tester) async {
      await tester.ensureVisible(find.byIcon(Icons.login));
      await tester.tap(find.byIcon(Icons.login));
      await tester.pump();
    },
  );
}
