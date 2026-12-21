import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/achievements/data/mock_achievements.dart';
import 'package:halqa_app/features/achievements/data/mock_achievements_repository.dart';
import 'package:halqa_app/features/achievements/model/achievement_badge_model.dart';
import 'package:halqa_app/features/achievements/model/achievements_model.dart';
import 'package:halqa_app/features/achievements/viewmodel/achievements_cubit.dart';

void main() {
  final today = DateTime(2026, 12, 21);

  test('الإجمالي = مجموع السجل، والمهارات من التبادلات بلا تكرار', () {
    final exchanges = mockCompletedExchanges(today);
    final model = AchievementsModel(
      exchanges: exchanges,
      badges: mockBadges(completedCount: exchanges.length),
    );
    expect(model.totalPoints, 400);
    expect(model.taughtSkills, ['الفيزياء', 'برمجة Python', 'مهارات الإلقاء']);
    expect(model.learnedSkills, ['التصميم الجرافيكي', 'الروبوتات']);
    // 10 و3 ديسمبر في الشهر الحالي، والباقي في نوفمبر.
    expect(model.completedInMonthOf(today), 2);
    expect(AchievementsModel.fromMap(model.toMap()), model);
  });

  test('بلا تبادلات: كل الأوسمة مقفولة والسفير 0 من 5', () {
    final badges = mockBadges(completedCount: 0);
    expect(badges.where((b) => b.isEarned), isEmpty);
    final ambassador = badges.last;
    expect(ambassador.badge, AchievementBadge.knowledgeAmbassador);
    expect((ambassador.progress, ambassador.target), (0, ambassadorTarget));
  });

  test('الهدف الشهري يُحفظ ويُزال', () async {
    final repo = MockAchievementsRepository(delay: Duration.zero);
    final cubit = AchievementsCubit(repo);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.achievements!.monthlyGoal, 5);
    expect(await cubit.setMonthlyGoal(8), isTrue);
    expect(cubit.state.achievements!.monthlyGoal, 8);
    expect((await repo.fetchAchievements()).monthlyGoal, 8);
    expect(await cubit.setMonthlyGoal(null), isTrue);
    expect(cubit.state.achievements!.monthlyGoal, isNull);
    await cubit.close();
  });
}
