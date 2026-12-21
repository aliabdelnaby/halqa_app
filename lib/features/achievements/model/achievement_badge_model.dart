import 'package:equatable/equatable.dart';

/// الأوسمة الأربعة في التصميم، بترتيب العرض.
enum AchievementBadge {
  firstExchange,
  inspiringTeacher,
  weeklyStreak,
  knowledgeAmbassador,
}

/// حالة وسام عند الطالب: مكتسب أو مقفول، وتقدّمه إن كان له عدد مطلوب.
/// للعرض فقط: الحالة ثابتة في البيانات الوهمية والحساب الحقيقي للخادم.
class AchievementBadgeModel extends Equatable {
  const AchievementBadgeModel({
    required this.badge,
    required this.isEarned,
    this.progress,
    this.target,
  });

  factory AchievementBadgeModel.fromMap(Map<String, dynamic> map) =>
      AchievementBadgeModel(
        badge: AchievementBadge.values.byName(map['badge'] as String),
        isEarned: map['is_earned'] as bool,
        progress: map['progress'] as int?,
        target: map['target'] as int?,
      );

  final AchievementBadge badge;
  final bool isEarned;

  /// يظهر «التقدم من الهدف» تحت الوسام المقفول إن وُجدا.
  final int? progress;
  final int? target;

  Map<String, dynamic> toMap() => {
    'badge': badge.name,
    'is_earned': isEarned,
    'progress': progress,
    'target': target,
  };

  @override
  List<Object?> get props => [badge, isEarned, progress, target];
}
