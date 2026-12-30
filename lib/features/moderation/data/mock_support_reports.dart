import '../model/support_report_model.dart';

/// بلاغان وهميان بنفس التصميم، والمحلول برد فريق الدعم، وأوقاتهما من [now].
List<SupportReportModel> mockSupportReports(DateTime now) => [
  SupportReportModel(
    id: 'r-1',
    type: SupportRequestType.technicalIssue,
    subject: 'تعذّر فتح مرفق',
    createdAt: now.subtract(const Duration(days: 2)),
  ),
  SupportReportModel(
    id: 'r-2',
    type: SupportRequestType.reportContent,
    subject: 'رسالة غير مناسبة',
    status: SupportReportStatus.resolved,
    createdAt: now.subtract(const Duration(days: 7)),
    reply: 'راجعنا المحادثة واتخذنا الإجراء المناسب، شكرًا لبلاغك.',
  ),
];
