import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/model/match_factor.dart';
import 'package:halqa_app/features/matching/viewmodel/match_details_cubit.dart';
import 'package:halqa_app/features/matching/viewmodel/matches_cubit.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_repository.dart';
import 'package:halqa_app/features/moderation/data/mock_moderation_store.dart';
import 'package:halqa_app/features/moderation/model/blocked_student_model.dart';
import 'package:halqa_app/features/moderation/model/student_report_model.dart';
import 'package:halqa_app/features/moderation/viewmodel/blocked_students_cubit.dart';
import 'package:halqa_app/features/moderation/viewmodel/student_safety_cubit.dart';
import 'package:halqa_app/features/moderation/viewmodel/student_safety_state.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';

const _fahad = BlockedStudentModel(
  id: 'mock-1',
  username: 'fahad_design',
  displayName: 'فهد العتيبي',
);

void main() {
  late MockModerationStore store;
  late MockModerationRepository moderation;
  late MockMatchingRepository matching;

  setUp(() {
    store = MockModerationStore();
    moderation = MockModerationRepository(store: store, delay: Duration.zero);
    matching = MockMatchingRepository(
      delay: Duration.zero,
      moderationStore: store,
    );
  });

  test('تحليل النسبة لكل مقترح يساوي نسبته ولا يتجاوز الأوزان', () async {
    for (final s in MockMatchingRepository.defaultSuggestions) {
      final details = await matching.fetchMatchDetails(s.id);
      final total = MatchFactor.values.fold(
        0,
        (sum, f) => sum + details.scoreOf(f),
      );
      expect(total, s.score, reason: s.id);
      for (final f in MatchFactor.values) {
        expect(details.scoreOf(f), lessThanOrEqualTo(f.weight));
      }
      // المتبادل وحده فيه ما تعلّمه أنت.
      expect(details.youTeach != null, s.isMutual, reason: s.id);
    }
  });

  test('البلاغ بـ«أخرى» يحتاج نصاً', () {
    expect(
      const StudentReportModel(reason: ReportReason.other, note: ' ').isValid,
      isFalse,
    );
    expect(
      const StudentReportModel(reason: ReportReason.other, note: 'x').isValid,
      isTrue,
    );
    expect(
      const StudentReportModel(reason: ReportReason.misleadingInfo).isValid,
      isTrue,
    );
  });

  test('البلاغ يُحفظ والحظر يخفي الطالب من التطابقات وتفاصيله', () async {
    final safety = StudentSafetyCubit(moderation);
    await safety.report(
      'mock-1',
      const StudentReportModel(reason: ReportReason.inappropriateBehavior),
    );
    expect(safety.state.outcome, SafetyOutcome.reported);
    expect(store.reports.single.$1, 'mock-1');

    final matches = MatchesCubit(
      matching,
      MockMySkillsRepository(delay: Duration.zero),
    );
    await matches.load();
    expect(matches.state.matches.length, 5);

    await safety.block(_fahad);
    expect(safety.state.outcome, SafetyOutcome.blocked);
    // التغيير يعيد تحميل التطابقات تلقائياً.
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect(matches.state.matches.map((m) => m.id), isNot(contains('mock-1')));
    expect((await matching.fetchOverview()).opportunitiesCount, 4);

    final details = MatchDetailsCubit(matching, 'mock-1');
    await details.load();
    expect(details.state.status, LoadStatus.failure);

    await safety.close();
    await matches.close();
    await details.close();
  });

  test('قائمة المحظورين وإلغاء الحظر', () async {
    store.block(_fahad);
    final cubit = BlockedStudentsCubit(moderation);
    await cubit.load();
    expect(cubit.state.students, [_fahad]);

    expect(await cubit.unblock(_fahad), isTrue);
    expect(cubit.state.students, isEmpty);
    expect(cubit.state.unblockingId, isNull);
    expect((await matching.fetchOverview()).opportunitiesCount, 5);
    await cubit.close();
  });
}
