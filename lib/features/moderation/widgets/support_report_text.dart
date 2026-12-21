import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';

/// اسم نوع الطلب بلغة التطبيق (الزميل من جنس الطالب نفسه).
extension SupportRequestTypeText on SupportRequestType {
  String label(AppLocalizations l10n, StudentGender gender) => switch (this) {
    SupportRequestType.reportStudent => l10n.helpTypeReportStudent(gender.name),
    SupportRequestType.reportContent => l10n.helpTypeReportContent,
    SupportRequestType.technicalIssue => l10n.helpTypeTechnical,
    SupportRequestType.inquiry => l10n.helpTypeInquiry,
  };
}

/// وسم الحالة: «قيد المراجعة» برتقالي و«تم الحل» أخضر.
extension SupportReportStatusText on SupportReportStatus {
  String label(AppLocalizations l10n) => switch (this) {
    SupportReportStatus.inReview => l10n.helpStatusInReview,
    SupportReportStatus.resolved => l10n.helpStatusResolved,
  };

  AppChipTone get tone => switch (this) {
    SupportReportStatus.inReview => AppChipTone.warning,
    SupportReportStatus.resolved => AppChipTone.success,
  };
}
