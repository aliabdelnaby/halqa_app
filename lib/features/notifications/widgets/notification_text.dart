import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/notification_model.dart';

/// لون دائرة أيقونة الإشعار كما في التصميم.
enum NotificationIconTone { purple, teal, warning, success, error }

/// نص الإشعار وأيقونته بلغة التطبيق. الزميل من جنس الطالب نفسه (الفصل
/// تام)، فيُصاغ فعله بالجنس نفسه.
extension NotificationText on NotificationModel {
  String title(BuildContext context) {
    final l10n = context.l10n;
    return switch (type) {
      NotificationType.fullMatch => l10n.notificationFullMatchTitle,
      NotificationType.newRequest => l10n.notificationNewRequestTitle,
      NotificationType.sessionReminder => l10n.notificationSessionReminderTitle,
      NotificationType.requestAccepted => l10n.notificationRequestAcceptedTitle,
      NotificationType.ratingRequired => l10n.notificationRatingTitle,
      NotificationType.pointsEarned => l10n.notificationPointsTitle,
      NotificationType.requestRejected => l10n.notificationRequestRejectedTitle,
      NotificationType.skillApproved => l10n.notificationSkillApprovedTitle,
      NotificationType.reportUpdate => l10n.notificationReportTitle,
      NotificationType.sessionCancelled =>
        l10n.notificationSessionCancelledTitle,
      NotificationType.sessionMissed => l10n.notificationSessionMissedTitle,
      NotificationType.skillRemoved => l10n.notificationSkillRemovedTitle,
      NotificationType.announcement =>
        announcementTitle ?? l10n.notificationAnnouncementTitle,
      NotificationType.bioRemoved => l10n.notificationBioRemovedTitle,
      NotificationType.reportReviewed => l10n.notificationReportReviewedTitle,
    };
  }

  String body(BuildContext context, StudentGender gender) {
    final l10n = context.l10n;
    final g = gender.name;
    final peer = peerUsername ?? '';
    final session = sessionAt;
    return switch (type) {
      NotificationType.fullMatch => l10n.notificationFullMatchBody(
        matchScore ?? 0,
        peer,
      ),
      NotificationType.newRequest => l10n.notificationNewRequestBody(
        g,
        peer,
        myTeachSkill ?? '',
        myLearnSkill ?? '',
      ),
      NotificationType.sessionReminder => l10n.notificationSessionReminderBody(
        g,
        peer,
        session == null ? '' : context.timeOfDay(session),
      ),
      NotificationType.requestAccepted => l10n.notificationRequestAcceptedBody(
        g,
        peer,
        session == null ? '' : context.weekday(session),
        session == null ? '' : context.timeOfDay(session),
      ),
      NotificationType.ratingRequired => l10n.notificationRatingBody(g, peer),
      NotificationType.pointsEarned => l10n.notificationPointsBody(
        g,
        points ?? 0,
      ),
      NotificationType.requestRejected => l10n.notificationRequestRejectedBody(
        g,
        peer,
      ),
      NotificationType.skillApproved => l10n.notificationSkillApprovedBody(g),
      NotificationType.reportUpdate =>
        hasReply
            ? l10n.notificationReportRepliedBody(g)
            : l10n.notificationReportBody(g),
      NotificationType.sessionCancelled =>
        l10n.notificationSessionCancelledBody(
          g,
          peer,
          session == null ? '' : context.dayMonth(session),
          session == null ? '' : context.timeOfDay(session),
        ),
      NotificationType.sessionMissed => l10n.notificationSessionMissedBody(
        g,
        peer,
        session == null ? '' : context.dayMonth(session),
        session == null ? '' : context.timeOfDay(session),
      ),
      // اسم المهارة في حقل نوعها (أعلّمها أو أتعلمها).
      NotificationType.skillRemoved => l10n.notificationSkillRemovedBody(
        g,
        myTeachSkill ?? myLearnSkill ?? '',
      ),
      NotificationType.announcement => announcementBody ?? '',
      NotificationType.bioRemoved => l10n.notificationBioRemovedBody(g),
      NotificationType.reportReviewed => l10n.notificationReportReviewedBody(g),
    };
  }

  /// «منذ 10 دقائق»، «أمس • 4:15 م»، «قبل 3 أيام»، «قبل أسبوعين».
  String timeAgo(BuildContext context, DateTime now) =>
      context.timeAgo(createdAt, now);

  IconData get icon => switch (type) {
    NotificationType.fullMatch => Icons.groups,
    NotificationType.newRequest => Icons.swap_horiz,
    NotificationType.sessionReminder => Icons.watch_later,
    NotificationType.requestAccepted => Icons.check_circle,
    NotificationType.ratingRequired => Icons.star,
    NotificationType.pointsEarned => Icons.workspace_premium,
    NotificationType.requestRejected => Icons.cancel,
    NotificationType.skillApproved => Icons.verified,
    NotificationType.reportUpdate => Icons.flag,
    NotificationType.sessionCancelled => Icons.event_busy,
    NotificationType.sessionMissed => Icons.person_off,
    NotificationType.skillRemoved => Icons.remove_circle,
    NotificationType.announcement => Icons.campaign,
    NotificationType.bioRemoved => Icons.person_remove,
    NotificationType.reportReviewed => Icons.shield,
  };

  NotificationIconTone get tone => switch (type) {
    NotificationType.fullMatch ||
    NotificationType.pointsEarned => NotificationIconTone.teal,
    NotificationType.newRequest ||
    NotificationType.ratingRequired ||
    NotificationType.reportUpdate ||
    NotificationType.announcement => NotificationIconTone.purple,
    NotificationType.sessionReminder => NotificationIconTone.warning,
    NotificationType.requestAccepted ||
    NotificationType.skillApproved ||
    NotificationType.reportReviewed => NotificationIconTone.success,
    NotificationType.requestRejected ||
    NotificationType.sessionCancelled ||
    NotificationType.sessionMissed ||
    NotificationType.skillRemoved ||
    NotificationType.bioRemoved => NotificationIconTone.error,
  };
}
