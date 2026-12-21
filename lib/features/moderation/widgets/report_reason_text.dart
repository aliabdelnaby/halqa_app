import '../../../l10n/app_localizations.dart';
import '../model/student_report_model.dart';

/// نص سبب البلاغ.
extension ReportReasonText on ReportReason {
  String label(AppLocalizations l10n) => switch (this) {
    ReportReason.inappropriateBehavior => l10n.reportReasonBehavior,
    ReportReason.misleadingInfo => l10n.reportReasonMisleading,
    ReportReason.personalDataRequest => l10n.reportReasonPersonalData,
    ReportReason.other => l10n.reportReasonOther,
  };
}
