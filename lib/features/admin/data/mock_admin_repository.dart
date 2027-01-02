import 'dart:async';

import '../../../core/utils/paged_items.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../moderation/model/support_report_model.dart';
import '../../sessions/model/chat_message_model.dart';
import '../model/admin_alert_model.dart';
import '../model/admin_announcement_model.dart';
import '../model/admin_list_counts_model.dart';
import '../model/admin_overview_model.dart';
import '../model/admin_report_chats_model.dart';
import '../model/admin_report_model.dart';
import '../model/admin_settings_model.dart';
import '../model/admin_skill_review_model.dart';
import '../model/admin_student_details_model.dart';
import '../model/admin_student_model.dart';
import '../model/admin_subject_model.dart';
import '../model/admin_support_request_model.dart';
import 'admin_repository.dart';
import 'mock_admin_alerts.dart';
import 'mock_admin_chats.dart';
import 'mock_admin_data.dart';

/// واجهة المدير الوهمية في الذاكرة للعرض والاختبار ببيانات التصميم
/// (`MockAdminData`). عدد البلاغات المفتوحة وحالة الإيقاف تُحسب من القوائم
/// فتتحدث بعد كل إجراء.
class MockAdminRepository implements AdminRepository {
  MockAdminRepository({
    this.delay = const Duration(milliseconds: 500),
    List<AdminReportModel>? reports,
    List<AdminSupportRequestModel>? support,
    List<AdminStudentModel>? students,
    List<AdminSkillReviewModel>? skillReviews,
    List<AdminAnnouncementRecord>? announcements,
    List<AdminAlertModel>? alerts,
  }) : _alerts = alerts == null ? null : List.of(alerts),
       _announcements = announcements == null ? null : List.of(announcements),
       _reports = reports == null ? null : List.of(reports),
       _skillReviews = skillReviews == null ? null : List.of(skillReviews),
       _support = support == null ? null : List.of(support),
       _students = students ?? List.of(MockAdminData.students);

  final Duration delay;
  List<AdminReportModel>? _reports;
  List<AdminSupportRequestModel>? _support;
  List<AdminSkillReviewModel>? _skillReviews;
  List<AdminStudentModel> _students;
  List<AdminAnnouncementRecord>? _announcements;
  List<AdminAlertModel>? _alerts;
  final Map<String, String> _bios = Map.of(MockAdminData.bios);
  List<AdminSubjectModel> _subjects = List.of(MockAdminData.subjects);

  /// المهارات المحذوفة من صفحة الطالب (المهارات نفسها لكل الطلاب).
  final Set<String> _deletedSkills = {};
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;
  final Map<AdminRetention, int> _retention = {
    AdminRetention.chat: 90,
    AdminRetention.attachments: 30,
    AdminRetention.closedReports: 365,
  };

  List<AdminReportModel> get _reportList =>
      _reports ??= MockAdminData.reports(DateTime.now());
  List<AdminSupportRequestModel> get _supportList =>
      _support ??= MockAdminData.support(DateTime.now());
  List<AdminAlertModel> get _alertList =>
      _alerts ??= mockAdminAlerts(DateTime.now());
  List<AdminSkillReviewModel> get _skillReviewList =>
      _skillReviews ??= MockAdminData.skillReviews(DateTime.now());

  Future<void> _wait() => Future<void>.delayed(delay);

  bool _isSuspended(String? id) =>
      _students.any((s) => s.id == id && s.suspended);

  int _openReportsOf(String? id) =>
      _reportList.where((r) => r.isOpen && r.reportedId == id).length;

  @override
  Future<AdminOverviewModel> fetchOverview() async {
    await _wait();
    return AdminOverviewModel(
      students: 48,
      maleStudents: 26,
      femaleStudents: 22,
      newStudentsWeek: 7,
      suspendedStudents: _students.where((s) => s.suspended).length,
      pendingRequests: 9,
      upcomingSessions: 14,
      completedSessions: 63,
      openReports: _reportList.where((r) => r.isOpen).length,
      openSupport: _supportList.where((r) => r.isOpen).length,
      pendingSkills: _skillReviewList.length,
      unreadAlerts: _alertList.where((a) => !a.isRead).length,
    );
  }

  @override
  Future<PageResult<AdminAlertModel>> fetchAlerts({
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await _wait();
    return PageResult.slice(_alertList, offset, limit);
  }

  @override
  Future<void> markAlertRead(String alertId) async {
    await _wait();
    _alerts = [for (final a in _alertList) a.id == alertId ? a.markRead() : a];
    _changes.add(null);
  }

  @override
  Future<void> markAllAlertsRead() async {
    await _wait();
    _alerts = [for (final a in _alertList) a.markRead()];
    _changes.add(null);
  }

  @override
  Future<PageResult<AdminReportModel>> fetchReports(
    AdminReportStatus status, {
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await _wait();
    return PageResult.slice(
      [
        for (final r in _reportList)
          if (r.status == status)
            r.copyWith(
              reportedSuspended:
                  r.reportedSuspended || _isSuspended(r.reportedId),
              reportedOpenReports: _openReportsOf(r.reportedId),
            ),
      ],
      offset,
      limit,
    );
  }

  @override
  Future<AdminListCountsModel> fetchListCounts() async {
    await _wait();
    int reports(AdminReportStatus s) =>
        _reportList.where((r) => r.status == s).length;
    int support(SupportReportStatus s) =>
        _supportList.where((r) => r.status == s).length;
    return AdminListCountsModel(
      students: _students.length,
      openReports: reports(AdminReportStatus.open),
      closedReports: reports(AdminReportStatus.closed),
      supportInReview: support(SupportReportStatus.inReview),
      supportResolved: support(SupportReportStatus.resolved),
    );
  }

  @override
  Future<void> closeReport(String reportId) async {
    await _wait();
    _reports = [
      for (final r in _reportList)
        r.id == reportId && r.isOpen
            ? r.copyWith(
                status: AdminReportStatus.closed,
                closedAt: DateTime.now(),
              )
            : r,
    ];
    _changes.add(null);
  }

  @override
  Future<AdminReportChatsModel> fetchReportChats(String reportId) async {
    await _wait();
    return MockAdminChats.chats(reportId, DateTime.now());
  }

  @override
  Future<PageResult<ChatMessageModel>> fetchReportMessages(
    String reportId,
    String sessionId, {
    int offset = 0,
    int limit = ChatMessageModel.pageSize,
  }) async {
    await _wait();
    return PageResult.slice(
      MockAdminChats.messages(sessionId, DateTime.now()),
      offset,
      limit,
    );
  }

  @override
  Future<void> setSuspended(String studentId, {required bool suspended}) async {
    await _wait();
    _students = [
      for (final s in _students)
        s.id == studentId ? s.copyWith(suspended: suspended) : s,
    ];
    // بلاغ عن طالب ليس في القائمة يحمل حالته بنفسه.
    _reports = [
      for (final r in _reportList)
        r.reportedId == studentId
            ? r.copyWith(reportedSuspended: suspended)
            : r,
    ];
  }

  @override
  Future<PageResult<AdminSupportRequestModel>> fetchSupportRequests(
    SupportReportStatus status, {
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await _wait();
    return PageResult.slice(
      [
        for (final r in _supportList)
          if (r.status == status) r,
      ],
      offset,
      limit,
    );
  }

  @override
  Future<void> resolveSupport(String requestId, {String? reply}) async {
    await _wait();
    _support = [
      for (final r in _supportList)
        r.id == requestId && r.isOpen
            ? r.copyWith(
                status: SupportReportStatus.resolved,
                resolvedAt: DateTime.now(),
                reply: reply,
              )
            : r,
    ];
    _changes.add(null);
  }

  @override
  Future<PageResult<AdminStudentModel>> fetchStudents({
    String query = '',
    AdminStudentFilter filter = AdminStudentFilter.all,
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await _wait();
    bool passes(AdminStudentModel s) => switch (filter) {
      AdminStudentFilter.all => true,
      AdminStudentFilter.male => s.gender == StudentGender.male,
      AdminStudentFilter.female => s.gender == StudentGender.female,
      AdminStudentFilter.suspended => s.suspended,
    };
    return PageResult.slice(
      [
        for (final s in _studentList())
          if (s.matches(query) && passes(s)) s,
      ],
      offset,
      limit,
    );
  }

  List<AdminStudentModel> _studentList() => [
    for (final s in _students)
      AdminStudentModel(
        id: s.id,
        username: s.username,
        name: s.name,
        gender: s.gender,
        stage: s.stage,
        grade: s.grade,
        suspended: s.suspended,
        exchanges: s.exchanges,
        openReports: _openReportsOf(s.id),
      ),
  ];

  @override
  Future<AdminStudentDetailsModel> fetchStudent(String studentId) async {
    await _wait();
    final student = _studentList().firstWhere((s) => s.id == studentId);
    final now = DateTime.now();
    return AdminStudentDetailsModel(
      student: student,
      joinedAt: now.subtract(const Duration(days: 48)),
      bio: _bios[studentId],
      sessions: student.exchanges + 3,
      // أول طالب بغياب متكرر لتظهر حالة التنبيه.
      noShows: studentId == MockAdminData.students.first.id ? 2 : 0,
      rating: student.exchanges > 0 ? 4.6 : null,
      teach: [
        for (final s in MockAdminData.teachSkills)
          if (!_deletedSkills.contains(s.id)) s,
      ],
      learn: [
        for (final s in MockAdminData.learnSkills)
          if (!_deletedSkills.contains(s.id)) s,
      ],
      reports: [
        for (final r in _reportList)
          if (r.reportedId == studentId)
            AdminStudentReportModel(
              id: r.id,
              reason: r.reason,
              status: r.status,
              createdAt: r.createdAt,
              note: r.note,
            ),
      ],
    );
  }

  @override
  Future<PageResult<AdminSkillReviewModel>> fetchSkillReviews({
    int offset = 0,
    int limit = PageResult.size,
  }) async {
    await _wait();
    return PageResult.slice(_skillReviewList, offset, limit);
  }

  void _removeReview(String skillId) => _skillReviews = [
    for (final s in _skillReviewList)
      if (s.id != skillId) s,
  ];

  @override
  Future<void> approveSkill(String skillId) async {
    await _wait();
    _removeReview(skillId);
    _changes.add(null);
  }

  // الإشعار للطالب يكتبه الخادم؛ لا طالب في الوهمي يصله.
  @override
  Future<void> deleteSkill(String skillId) async {
    await _wait();
    _deletedSkills.add(skillId);
    _removeReview(skillId);
    _changes.add(null);
  }

  // الإشعار للطالب يكتبه الخادم.
  @override
  Future<void> clearBio(String studentId) async {
    await _wait();
    _bios.remove(studentId);
  }

  @override
  Future<void> setGrade(
    String studentId, {
    required EducationStage stage,
    required int grade,
  }) async {
    await _wait();
    _students = [
      for (final s in _students)
        s.id == studentId ? s.copyWith(stage: stage, grade: grade) : s,
    ];
  }

  @override
  Future<AdminSettingsModel> fetchSettings() async {
    await _wait();
    return AdminSettingsModel(
      subjects: List.of(_subjects),
      retention: Map.of(_retention),
      adminName: 'مدير حلقة',
      adminEmail: 'admin@halqa.edu.sa',
    );
  }

  @override
  Future<void> saveSubject(AdminSubjectDraft draft) async {
    await _wait();
    final saved = AdminSubjectModel(
      id: draft.id ?? 'sub_${DateTime.now().microsecondsSinceEpoch}',
      title: draft.title,
      titleEn: draft.titleEn,
      group: draft.group,
    );
    final exists = _subjects.any((s) => s.id == draft.id);
    _subjects = exists
        ? [
            for (final s in _subjects)
              s.id == draft.id
                  ? AdminSubjectModel(
                      id: s.id,
                      title: saved.title,
                      titleEn: saved.titleEn,
                      group: saved.group,
                      isActive: s.isActive,
                    )
                  : s,
          ]
        : [..._subjects, saved];
  }

  @override
  Future<void> setSubjectActive(
    String subjectId, {
    required bool active,
  }) async {
    await _wait();
    _subjects = [
      for (final s in _subjects)
        s.id == subjectId ? s.copyWith(isActive: active) : s,
    ];
  }

  /// مواد في مهارات طلاب وهميين، فلا تُحذف.
  static const _usedSubjects = {'math', 'physics'};

  @override
  Future<void> deleteSubject(String subjectId) async {
    await _wait();
    if (_usedSubjects.contains(subjectId)) throw const SubjectInUseException();
    _subjects = [
      for (final s in _subjects)
        if (s.id != subjectId) s,
    ];
  }

  @override
  Future<void> setRetention(AdminRetention retention, int days) async {
    await _wait();
    _retention[retention] = days;
  }

  /// من قائمة الطلاب الوهمية: غير الموقوفين في الفئة.
  int _audienceOf(AdminAudience audience) => _students
      .where(
        (s) =>
            !s.suspended &&
            (audience.gender == null || s.gender == audience.gender) &&
            (audience.stage == null || s.stage == audience.stage),
      )
      .length;

  @override
  Future<int> countAudience(AdminAudience audience) async {
    await _wait();
    return _audienceOf(audience);
  }

  List<AdminAnnouncementRecord> get _log =>
      _announcements ??= MockAdminData.announcements(DateTime.now());

  // لا طلاب حقيقيون في الوهمي يصلهم الإشعار؛ يُسجَّل الإعلان بعدد فئته.
  @override
  Future<int> sendAnnouncement(AdminAnnouncementDraft draft) async {
    await _wait();
    final sent = _audienceOf(draft.audience);
    _announcements = [
      AdminAnnouncementRecord(
        id: 'announcement-${_log.length + 1}',
        title: draft.title.trim(),
        body: draft.body.trim(),
        audience: draft.audience,
        recipients: sent,
        sentAt: DateTime.now(),
      ),
      ..._log,
    ];
    return sent;
  }

  @override
  Future<List<AdminAnnouncementRecord>> fetchAnnouncementLog() async {
    await _wait();
    return List.of(_log);
  }
}
