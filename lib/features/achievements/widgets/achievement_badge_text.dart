import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../../auth/model/registration_model.dart';
import '../model/achievement_badge_model.dart';

/// لون مربع أيقونة الوسام المكتسب كما في التصميم.
enum BadgeIconTone { purple, teal, warning }

/// نص الوسام وأيقونته، بصيغة جنس الطالب.
extension AchievementBadgeText on AchievementBadge {
  String title(AppLocalizations l10n, StudentGender gender) => switch (this) {
    AchievementBadge.firstExchange => l10n.badgeFirstExchangeTitle,
    AchievementBadge.inspiringTeacher => l10n.badgeInspiringTeacherTitle(
      gender.name,
    ),
    AchievementBadge.weeklyStreak => l10n.badgeWeeklyStreakTitle,
    AchievementBadge.knowledgeAmbassador => l10n.badgeAmbassadorTitle(
      gender.name,
    ),
  };

  /// [target] العدد المطلوب من بيانات الوسام (لـ«سفير المعرفة»).
  String body(AppLocalizations l10n, StudentGender gender, {int? target}) =>
      switch (this) {
        AchievementBadge.firstExchange => l10n.badgeFirstExchangeBody(
          gender.name,
        ),
        AchievementBadge.inspiringTeacher => l10n.badgeInspiringTeacherBody(
          gender.name,
        ),
        AchievementBadge.weeklyStreak => l10n.badgeWeeklyStreakBody,
        AchievementBadge.knowledgeAmbassador => l10n.badgeAmbassadorBody(
          gender.name,
          target ?? 0,
        ),
      };

  IconData get icon => switch (this) {
    AchievementBadge.firstExchange => Icons.swap_horiz,
    AchievementBadge.inspiringTeacher => Icons.workspace_premium,
    AchievementBadge.weeklyStreak => Icons.local_fire_department,
    AchievementBadge.knowledgeAmbassador => Icons.public,
  };

  BadgeIconTone get tone => switch (this) {
    AchievementBadge.firstExchange => BadgeIconTone.purple,
    AchievementBadge.inspiringTeacher => BadgeIconTone.teal,
    AchievementBadge.weeklyStreak => BadgeIconTone.warning,
    AchievementBadge.knowledgeAmbassador => BadgeIconTone.teal,
  };
}
