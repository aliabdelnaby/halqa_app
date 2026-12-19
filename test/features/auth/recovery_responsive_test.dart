import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/contact_target_model.dart';
import 'package:halqa_app/features/auth/view/recover_account_screen.dart';
import 'package:halqa_app/features/auth/view/recovery_otp_screen.dart';
import 'package:halqa_app/features/auth/view/recovery_success_screen.dart';
import 'package:halqa_app/features/auth/view/reset_password_screen.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';
import 'package:halqa_app/shared/widgets/app_segmented_tabs.dart';

import '../../helpers/responsive_test_helper.dart';

/// يضغط الزر الرئيسي والحقول فارغة، فتظهر رسائل الخطأ تحت الحقول.
Future<void> _submitEmpty(WidgetTester tester) async {
  final button = find.byType(AppPrimaryButton);
  await tester.ensureVisible(button);
  await tester.tap(button);
  await tester.pump();
}

void main() {
  testResponsive(
    'recover account',
    () => const RecoverAccountScreen(),
    interact: (tester) async {
      await _submitEmpty(tester);
      // التبديل لتبويب البريد ثم الخطأ في حقله.
      await tester.tap(
        find
            .descendant(
              of: find.byType(AppSegmentedTabs),
              matching: find.byType(InkWell),
            )
            .last,
      );
      await tester.pump();
      await _submitEmpty(tester);
    },
  );

  testResponsive(
    'recovery code',
    () => const RecoveryOtpScreen(
      target: ContactTargetModel(
        channel: ContactChannel.phone,
        destination: '+966512345678',
      ),
    ),
    interact: (tester) async {
      await tester.enterText(find.byType(TextField), '123');
      await tester.pump();
    },
  );

  testResponsive(
    'reset password',
    () => const ResetPasswordScreen(),
    interact: _submitEmpty,
  );

  testResponsive('recovery success', () => const RecoverySuccessScreen());
}
