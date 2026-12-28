import '../../requests/data/mock_exchange_store.dart';
import '../model/achievements_model.dart';
import '../model/completed_exchange_model.dart';
import 'achievements_repository.dart';
import 'mock_achievements.dart';

/// إنجازات وهمية بنفس التصميم. الهدف الشهري يُحفظ في الذاكرة حتى يُغلق
/// التطبيق. مع [exchanges] فارغة تظهر حالة «لم تكمل أي تبادل بعد».
class MockAchievementsRepository implements AchievementsRepository {
  MockAchievementsRepository({
    this.delay = const Duration(milliseconds: 500),
    this.exchanges,
    this.rating = 4.9,
    this.monthlyGoal = 5,
    this.store,
  });

  final Duration delay;

  /// بلا قيمة تُبنى التبادلات الوهمية من اليوم.
  final List<CompletedExchangeModel>? exchanges;

  /// نفس تقييم الحساب في حسابي.
  final double? rating;

  /// يتغير بعد الحفظ من اللوحة.
  int? monthlyGoal;

  /// المخزن المشترك: الجلسات المكتملة بالتقييم تُضاف للسجل.
  final MockExchangeStore? store;

  @override
  Stream<void> get changes => store?.changes ?? const Stream.empty();

  @override
  Future<AchievementsModel> fetchAchievements() async {
    await Future<void>.delayed(delay);
    // ما اكتمل أثناء التشغيل أولاً، ثم السجل الوهمي.
    final list = [
      ...?store?.completedExchanges,
      ...exchanges ?? mockCompletedExchanges(DateTime.now()),
    ];
    return AchievementsModel(
      exchanges: list,
      badges: mockBadges(completedCount: list.length),
      rating: list.isEmpty ? null : rating,
      monthlyGoal: monthlyGoal,
    );
  }

  @override
  Future<void> updateMonthlyGoal(int? goal) async {
    await Future<void>.delayed(delay);
    monthlyGoal = goal;
  }
}
