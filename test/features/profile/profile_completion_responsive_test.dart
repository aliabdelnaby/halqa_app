import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/profile/view/profile_completion_screen.dart';
import 'package:halqa_app/features/profile/widgets/availability_slot_cell.dart';
import 'package:halqa_app/features/profile/widgets/profile_completion_hero_card.dart';

import '../../helpers/responsive_test_helper.dart';

void main() {
  Widget screen() => const ProfileCompletionScreen();

  // الحساب الوهمي بلا أوقات: 80% والجدول فارغ في آخر الصفحة.
  testResponsive(
    'profile completion',
    screen,
    interact: (tester) async {
      await tester.ensureVisible(find.byType(AvailabilitySlotCell).last);
      await tester.pump();
    },
  );

  // اختيار فترة يكمل الملف: الوسام بدل حلقة النسبة.
  testResponsive(
    'profile completion complete',
    screen,
    interact: (tester) async {
      final cell = find.byType(AvailabilitySlotCell).first;
      await tester.ensureVisible(cell);
      await tester.pump();
      await tester.tap(cell);
      await tester.pump();
      await tester.ensureVisible(find.byType(ProfileCompletionHeroCard));
      await tester.pump();
      expect(find.byIcon(Icons.verified), findsOneWidget);
    },
  );
}
