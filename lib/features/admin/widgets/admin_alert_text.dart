import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../model/admin_alert_model.dart';

/// لون دائرة أيقونة التنبيه: [danger] لما يمس الأمان مباشرة.
enum AdminAlertTone { danger, warning, info }

/// عنوان التنبيه ونصه وأيقونته. النص بلا جنس لأن المدير يرى الطلاب
/// والطالبات، والطالب يُذكر باسم المستخدم.
extension AdminAlertText on AdminAlertModel {
  String title(BuildContext context) {
    final l10n = context.l10n;
    return switch (type) {
      AdminAlertType.manyReports => l10n.adminAlertManyReportsTitle,
      AdminAlertType.reportBeforeSession => l10n.adminAlertSoonSessionTitle,
      AdminAlertType.repeatOffender => l10n.adminAlertRepeatOffenderTitle,
      AdminAlertType.repeatedNoShows => l10n.adminAlertNoShowsTitle,
      AdminAlertType.manyBlocks => l10n.adminAlertBlocksTitle,
      AdminAlertType.manyRejections => l10n.adminAlertRejectionsTitle,
      AdminAlertType.contactAttempts => l10n.adminAlertContactTitle,
      AdminAlertType.lowRatings => l10n.adminAlertLowRatingsTitle,
      AdminAlertType.repeatedScreenshots => l10n.adminAlertScreenshotsTitle,
      AdminAlertType.lateCancellations => l10n.adminAlertLateCancelsTitle,
      AdminAlertType.staleReport => l10n.adminAlertStaleReportTitle,
      AdminAlertType.staleSupport => l10n.adminAlertStaleSupportTitle,
    };
  }

  String body(BuildContext context) {
    final l10n = context.l10n;
    final who = switch (username) {
      final u? => '@$u',
      null => l10n.adminReportDeletedAccount,
    };
    return switch (type) {
      AdminAlertType.manyReports => l10n.adminAlertManyReportsBody(who, value),
      AdminAlertType.reportBeforeSession => l10n.adminAlertSoonSessionBody(
        who,
        value,
      ),
      AdminAlertType.repeatOffender => l10n.adminAlertRepeatOffenderBody(
        who,
        value,
      ),
      AdminAlertType.repeatedNoShows => l10n.adminAlertNoShowsBody(who, value),
      AdminAlertType.manyBlocks => l10n.adminAlertBlocksBody(who, value),
      AdminAlertType.manyRejections => l10n.adminAlertRejectionsBody(
        who,
        value,
      ),
      AdminAlertType.contactAttempts => l10n.adminAlertContactBody(who, value),
      AdminAlertType.lowRatings => l10n.adminAlertLowRatingsBody(who, value),
      AdminAlertType.repeatedScreenshots => l10n.adminAlertScreenshotsBody(
        who,
        value,
      ),
      AdminAlertType.lateCancellations => l10n.adminAlertLateCancelsBody(
        who,
        value,
      ),
      AdminAlertType.staleReport => l10n.adminAlertStaleReportBody(value),
      AdminAlertType.staleSupport => l10n.adminAlertStaleSupportBody(value),
    };
  }

  IconData get icon => switch (type) {
    AdminAlertType.manyReports => Icons.flag,
    AdminAlertType.reportBeforeSession => Icons.report,
    AdminAlertType.repeatOffender => Icons.gpp_bad,
    AdminAlertType.repeatedNoShows => Icons.person_off,
    AdminAlertType.manyBlocks => Icons.block,
    AdminAlertType.manyRejections => Icons.do_not_disturb_on,
    AdminAlertType.contactAttempts => Icons.phone_disabled,
    AdminAlertType.lowRatings => Icons.star_half,
    AdminAlertType.repeatedScreenshots => Icons.screenshot,
    AdminAlertType.lateCancellations => Icons.event_busy,
    AdminAlertType.staleReport => Icons.hourglass_bottom,
    AdminAlertType.staleSupport => Icons.support_agent,
  };

  AdminAlertTone get tone => switch (type) {
    AdminAlertType.manyReports ||
    AdminAlertType.reportBeforeSession ||
    AdminAlertType.repeatOffender ||
    AdminAlertType.contactAttempts => AdminAlertTone.danger,
    AdminAlertType.staleReport ||
    AdminAlertType.staleSupport => AdminAlertTone.info,
    _ => AdminAlertTone.warning,
  };
}
