import '../model/admin_overview_model.dart';
import '../model/admin_report_model.dart';
import '../../moderation/model/student_report_model.dart';
import 'admin_repository.dart';

/// واجهة المدير الوهمية في الذاكرة للعرض والاختبار: أرقام ثابتة، وبلاغان
/// مفتوحان عن الطالب نفسه وبلاغ مغلق. الأوقات تُحسب من أول تحميل.
class MockAdminRepository implements AdminRepository {
  MockAdminRepository({
    this.delay = const Duration(milliseconds: 500),
    List<AdminReportModel>? reports,
    this.openSupport = 2,
  }) : _items = reports;

  final Duration delay;

  /// طلبات الدعم المفتوحة في الأرقام (حتى يُبنى قسم الدعم).
  final int openSupport;
  List<AdminReportModel>? _items;

  List<AdminReportModel> get _list => _items ??= _initial(DateTime.now());

  static List<AdminReportModel> _initial(DateTime now) => [
    AdminReportModel(
      id: 'report-1',
      reason: ReportReason.personalDataRequest,
      status: AdminReportStatus.open,
      createdAt: now.subtract(const Duration(minutes: 25)),
      reporterUsername: 'fahad_design',
      reportedId: 'student-9',
      reportedUsername: 'majed_99',
      reportedName: 'ماجد سعد',
      reportedOpenReports: 2,
    ),
    AdminReportModel(
      id: 'report-2',
      reason: ReportReason.other,
      status: AdminReportStatus.open,
      createdAt: now.subtract(const Duration(hours: 5)),
      note: 'يطلب التواصل خارج المنصة بعد كل جلسة.',
      reporterUsername: 'omar_math',
      reportedId: 'student-9',
      reportedUsername: 'majed_99',
      reportedName: 'ماجد سعد',
      reportedOpenReports: 2,
    ),
    AdminReportModel(
      id: 'report-3',
      reason: ReportReason.misleadingInfo,
      status: AdminReportStatus.closed,
      createdAt: now.subtract(const Duration(days: 3)),
      closedAt: now.subtract(const Duration(days: 2)),
      reporterUsername: 'sultan_robot',
      reportedId: 'student-12',
      reportedUsername: 'nawaf_code',
      reportedName: 'نواف علي',
    ),
  ];

  @override
  Future<AdminOverviewModel> fetchOverview() async {
    await Future<void>.delayed(delay);
    return AdminOverviewModel(
      students: 48,
      maleStudents: 26,
      femaleStudents: 22,
      newStudentsWeek: 7,
      suspendedStudents: _list.where((r) => r.reportedSuspended).length,
      pendingRequests: 9,
      upcomingSessions: 14,
      completedSessions: 63,
      openReports: _list.where((r) => r.isOpen).length,
      openSupport: openSupport,
    );
  }

  @override
  Future<List<AdminReportModel>> fetchReports() async {
    await Future<void>.delayed(delay);
    return List.of(_list);
  }

  @override
  Future<void> closeReport(String reportId) async {
    await Future<void>.delayed(delay);
    final closed = _list.firstWhere((r) => r.id == reportId);
    if (!closed.isOpen) return;
    _items = [
      for (final r in _list)
        if (r.id == reportId)
          r.copyWith(
            status: AdminReportStatus.closed,
            closedAt: DateTime.now(),
            reportedOpenReports: r.reportedOpenReports - 1,
          )
        else if (r.reportedId == closed.reportedId)
          r.copyWith(reportedOpenReports: r.reportedOpenReports - 1)
        else
          r,
    ];
  }

  @override
  Future<void> setSuspended(String studentId, {required bool suspended}) async {
    await Future<void>.delayed(delay);
    _items = [
      for (final r in _list)
        r.reportedId == studentId
            ? r.copyWith(reportedSuspended: suspended)
            : r,
    ];
  }
}
