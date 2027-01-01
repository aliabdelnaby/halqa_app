import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/features/sessions/model/session_model.dart';
import 'package:halqa_app/features/sessions/widgets/session_phase_rebuilder.dart';

SessionModel _sessionAt(DateTime start) => SessionModel(
  id: 's',
  peerName: 'فهد',
  firstSkill: 'Python',
  secondSkill: 'التصميم',
  startsAt: start,
);

void main() {
  group('nextChangeAfter', () {
    final start = DateTime(2026, 12, 29, 16);
    final session = _sessionAt(start);

    test('قبل فتح الكتابة: فتحها، ثم البداية نفسها', () {
      expect(
        session.nextChangeAfter(start.subtract(const Duration(hours: 1))),
        session.writingOpensAt,
      );
      expect(
        session.nextChangeAfter(start.subtract(const Duration(minutes: 5))),
        start,
      );
    });

    test('بعد البداية: نهاية مهلة الغياب، ثم قفل الشات', () {
      expect(
        session.nextChangeAfter(start.add(const Duration(minutes: 1))),
        start.add(SessionModel.noShowAfter),
      );
      expect(
        session.nextChangeAfter(start.add(const Duration(minutes: 20))),
        session.endsAt.add(SessionModel.openAfterEnd),
      );
    });

    test('بعد القفل لا تغيير', () {
      expect(
        session.nextChangeAfter(start.add(const Duration(days: 3))),
        isNull,
      );
    });
  });

  testWidgets('يعيد البناء عند بداية الجلسة والشات مفتوح', (tester) async {
    var builds = 0;
    final session = _sessionAt(DateTime.now().add(const Duration(minutes: 5)));
    await tester.pumpWidget(
      SessionPhaseRebuilder(
        session: session,
        builder: (_) {
          builds++;
          return const SizedBox();
        },
      ),
    );
    expect(builds, 1);

    await tester.pump(const Duration(minutes: 4));
    expect(builds, 1);
    await tester.pump(const Duration(minutes: 2));
    expect(builds, 2);

    // الخروج يلغي المؤقت.
    await tester.pumpWidget(const SizedBox());
  });
}
