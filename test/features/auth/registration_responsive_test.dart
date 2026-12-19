import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/contact_target_model.dart';
import 'package:halqa_app/features/auth/model/legal_document.dart';
import 'package:halqa_app/features/auth/view/contact_verified_screen.dart';
import 'package:halqa_app/features/auth/view/legal_document_screen.dart';
import 'package:halqa_app/features/auth/view/register_otp_screen.dart';
import 'package:halqa_app/features/auth/view/register_screen.dart';
import 'package:halqa_app/features/auth/view/registration_success_screen.dart';
import 'package:halqa_app/features/auth/view/student_profile_screen.dart';
import 'package:halqa_app/features/auth/view/terms_consents_screen.dart';
import 'package:halqa_app/features/auth/widgets/consent_tile.dart';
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
    'register',
    () => const RegisterScreen(),
    interact: (tester) async {
      await _submitEmpty(tester);
      // تبويب البريد ثم الأخطاء مرة أخرى.
      final emailTab = find
          .descendant(
            of: find.byType(AppSegmentedTabs),
            matching: find.byType(InkWell),
          )
          .last;
      await tester.ensureVisible(emailTab);
      await tester.tap(emailTab);
      await tester.pump();
      await _submitEmpty(tester);
    },
  );

  testResponsive(
    'register code',
    () => const RegisterOtpScreen(
      target: ContactTargetModel(
        channel: ContactChannel.phone,
        destination: '+966512345890',
      ),
    ),
    interact: (tester) async {
      await tester.enterText(find.byType(TextField), '123');
      await tester.pump();
    },
  );

  testResponsive('contact verified', () => const ContactVerifiedScreen());

  testResponsive(
    'student profile',
    () => const StudentProfileScreen(),
    interact: _submitEmpty,
  );

  testResponsive(
    'terms and consents',
    () => const TermsConsentsScreen(),
    interact: (tester) async {
      for (final tile in find.byType(ConsentTile).evaluate().toList()) {
        final finder = find.byWidget(tile.widget);
        await tester.ensureVisible(finder);
        await tester.tap(finder);
        await tester.pump();
      }
    },
  );

  for (final document in LegalDocument.values) {
    testResponsive(
      'legal ${document.name}',
      () => LegalDocumentScreen(document: document),
      interact: (tester) async {
        // نمرّ على الوثيقة كلها حتى تُبنى كل أقسامها.
        await tester.fling(
          find.byType(ListView),
          const Offset(0, -20000),
          5000,
        );
        await tester.pump(const Duration(seconds: 1));
      },
    );
  }

  testResponsive(
    'registration success',
    () => const RegistrationSuccessScreen(),
  );
}
