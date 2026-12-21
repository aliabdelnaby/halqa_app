import 'package:equatable/equatable.dart';

import 'achievement_badge_model.dart';
import 'completed_exchange_model.dart';

/// إنجازات الطالب: التبادلات المكتملة (ومنها النقاط والمهارات)، والتقييم،
/// والأوسمة، والهدف الشهري الاختياري.
class AchievementsModel extends Equatable {
  const AchievementsModel({
    required this.exchanges,
    required this.badges,
    this.rating,
    this.monthlyGoal,
  });

  factory AchievementsModel.fromMap(Map<String, dynamic> map) =>
      AchievementsModel(
        exchanges: [
          for (final e in map['exchanges'] as List)
            CompletedExchangeModel.fromMap(e as Map<String, dynamic>),
        ],
        badges: [
          for (final b in map['badges'] as List)
            AchievementBadgeModel.fromMap(b as Map<String, dynamic>),
        ],
        rating: (map['rating'] as num?)?.toDouble(),
        monthlyGoal: map['monthly_goal'] as int?,
      );

  /// حدود الهدف الشهري (عدد التبادلات).
  static const int minMonthlyGoal = 1;
  static const int maxMonthlyGoal = 10;

  /// الأحدث أولاً.
  final List<CompletedExchangeModel> exchanges;
  final List<AchievementBadgeModel> badges;

  /// بلا قيمة قبل أول تقييم.
  final double? rating;

  /// بلا قيمة إن لم يحدد الطالب هدفاً.
  final int? monthlyGoal;

  /// مجموع السجل نفسه، فلا يختلف الإجمالي عن البنود.
  int get totalPoints => exchanges.fold(0, (sum, e) => sum + e.points);

  /// المهارات بلا تكرار وبترتيب أول ظهور.
  List<String> get taughtSkills =>
      exchanges.map((e) => e.taughtSkill).toSet().toList();
  List<String> get learnedSkills =>
      exchanges.map((e) => e.learnedSkill).toSet().toList();

  /// تبادلات الشهر الحالي، لتقدّم الهدف الشهري.
  int completedInMonthOf(DateTime now) => exchanges
      .where(
        (e) =>
            e.completedAt.year == now.year && e.completedAt.month == now.month,
      )
      .length;

  AchievementsModel copyWith({int? Function()? monthlyGoal}) =>
      AchievementsModel(
        exchanges: exchanges,
        badges: badges,
        rating: rating,
        monthlyGoal: monthlyGoal != null ? monthlyGoal() : this.monthlyGoal,
      );

  Map<String, dynamic> toMap() => {
    'exchanges': [for (final e in exchanges) e.toMap()],
    'badges': [for (final b in badges) b.toMap()],
    'rating': rating,
    'monthly_goal': monthlyGoal,
  };

  @override
  List<Object?> get props => [exchanges, badges, rating, monthlyGoal];
}
