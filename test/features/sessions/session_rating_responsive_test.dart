import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/auth/model/registration_model.dart';
import 'package:halqa_app/features/sessions/view/session_rating_screen.dart';
import 'package:halqa_app/features/sessions/widgets/rating_sent_card.dart';
import 'package:halqa_app/shared/widgets/app_primary_button.dart';

import '../../helpers/responsive_test_helper.dart';

Future<void> _stars(WidgetTester tester, int count) async {
  final star = find.byIcon(Icons.star_outline_rounded).at(count - 1);
  await tester.ensureVisible(star);
  await tester.pump();
  await tester.tap(star);
  await tester.pump();
}

void main() {
  Widget screen() => const SessionRatingScreen(
    sessionId: 'session-live',
    gender: StudentGender.male,
  );

  testResponsive('session rating', screen);

  // 4 نجوم ثم «أخرى» يُظهر حقل الملاحظة.
  testResponsive(
    'session rating with note',
    screen,
    interact: (tester) async {
      await _stars(tester, 4);
      final other = find.byType(FilterChip).last;
      await tester.ensureVisible(other);
      await tester.tap(other);
      await tester.pump();
      expect(find.byType(TextField), findsOneWidget);
    },
  );

  // بعد الإرسال: بطاقة «تم إرسال تقييمك».
  testResponsive(
    'session rating sent',
    screen,
    interact: (tester) async {
      await _stars(tester, 2);
      await tester.tap(find.byType(AppPrimaryButton));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(RatingSentCard), findsOneWidget);
    },
  );
}
