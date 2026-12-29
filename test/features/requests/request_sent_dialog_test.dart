import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/requests/widgets/request_sent_dialog.dart';

import '../../helpers/responsive_test_helper.dart';

/// زر يفتح النافذة بأسماء مهارات طويلة حتى يظهر أي تجاوز.
class _Host extends StatelessWidget {
  const _Host();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: FilledButton(
        onPressed: () => showRequestSentDialog(
          context,
          gender: StudentGender.female,
          peerUsername: 'reem_design_and_art',
          teachSkill: 'البرمجة بلغة Python للمبتدئين',
          learnSkill: 'التصميم الجرافيكي والهوية البصرية',
          startsAt: DateTime(2027, 1, 3, 16),
        ),
        child: const Text('open'),
      ),
    ),
  );
}

void main() {
  testResponsive(
    'request sent dialog',
    () => const _Host(),
    interact: (tester) async {
      await tester.tap(find.text('open'));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(Dialog), findsOneWidget);
    },
  );
}
