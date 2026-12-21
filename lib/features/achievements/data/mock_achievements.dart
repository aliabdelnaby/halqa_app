import '../model/achievement_badge_model.dart';
import '../model/completed_exchange_model.dart';

/// التبادلات المكتملة الوهمية، أسبوعياً من اليوم إلى الوراء (فتصح سلسلة
/// الأسابيع الأربعة). المهارات من مهارات الحساب نفسه: يعلّم Python والفيزياء
/// والإلقاء، ويتعلّم التصميم والروبوتات. الزملاء ذكور.
List<CompletedExchangeModel> mockCompletedExchanges(DateTime today) {
  DateTime daysAgo(int days) =>
      DateTime(today.year, today.month, today.day - days);
  return [
    CompletedExchangeModel(
      id: 'done-1',
      peerUsername: 'fahad_design',
      taughtSkill: 'الفيزياء',
      learnedSkill: 'التصميم الجرافيكي',
      completedAt: daysAgo(11),
    ),
    CompletedExchangeModel(
      id: 'done-2',
      peerUsername: 'faisal_robot',
      taughtSkill: 'برمجة Python',
      learnedSkill: 'الروبوتات',
      completedAt: daysAgo(18),
    ),
    CompletedExchangeModel(
      id: 'done-3',
      peerUsername: 'omar_eng',
      taughtSkill: 'مهارات الإلقاء',
      learnedSkill: 'التصميم الجرافيكي',
      completedAt: daysAgo(25),
    ),
    CompletedExchangeModel(
      id: 'done-4',
      peerUsername: 'sultan_robot',
      taughtSkill: 'الفيزياء',
      learnedSkill: 'الروبوتات',
      completedAt: daysAgo(32),
    ),
  ];
}

/// عدد تبادلات وسام «سفير المعرفة».
const int ambassadorTarget = 5;

/// حالة الأوسمة (للعرض فقط، ثابتة): مع التبادلات الأربعة كما في التصميم،
/// وبلا تبادلات كلها مقفولة.
List<AchievementBadgeModel> mockBadges({required int completedCount}) {
  final started = completedCount > 0;
  return [
    AchievementBadgeModel(
      badge: AchievementBadge.firstExchange,
      isEarned: started,
    ),
    AchievementBadgeModel(
      badge: AchievementBadge.inspiringTeacher,
      isEarned: started,
    ),
    AchievementBadgeModel(
      badge: AchievementBadge.weeklyStreak,
      isEarned: started,
    ),
    AchievementBadgeModel(
      badge: AchievementBadge.knowledgeAmbassador,
      isEarned: false,
      progress: completedCount,
      target: ambassadorTarget,
    ),
  ];
}
