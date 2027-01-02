import '../../../core/utils/paged_items.dart';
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

/// واجهة المدير: الأرقام، والبلاغات وطلبات الدعم، والطلاب، والمواد ومدد
/// الاحتفاظ. للمدير وحده (الخادم يرفض غيره).
abstract interface class AdminRepository {
  /// يُطلق بعد إغلاق بلاغ أو حل طلب دعم أو مراجعة مهارة، فيتحدث عدّاد تبويب
  /// البلاغات.
  Stream<void> get changes;

  Future<AdminOverviewModel> fetchOverview();

  /// تنبيهات المدير، الأحدث أولاً، صفحة بعد صفحة.
  Future<PageResult<AdminAlertModel>> fetchAlerts({
    int offset = 0,
    int limit = PageResult.size,
  });

  /// قراءة تنبيه أو الكل تُطلق [changes] فتختفي نقطة الجرس.
  Future<void> markAlertRead(String alertId);

  Future<void> markAllAlertsRead();

  /// بلاغات حالة واحدة (مفتوحة أو مغلقة)، الأحدث أولاً.
  Future<PageResult<AdminReportModel>> fetchReports(
    AdminReportStatus status, {
    int offset = 0,
    int limit = PageResult.size,
  });

  /// عدّادات التبويبات الفرعية وعدد الطلاب.
  Future<AdminListCountsModel> fetchListCounts();

  Future<void> closeReport(String reportId);

  /// طرفا البلاغ وجلساتهما التي فيها رسائل، أياً كان مكان البلاغ.
  Future<AdminReportChatsModel> fetchReportChats(String reportId);

  /// صفحة من رسائل جلسة من جلسات البلاغ، الأقدم أولاً: صاحب البلاغ «me»
  /// والمُبلَّغ عنه «peer».
  Future<PageResult<ChatMessageModel>> fetchReportMessages(
    String reportId,
    String sessionId, {
    int offset = 0,
    int limit = ChatMessageModel.pageSize,
  });

  /// الإيقاف يُخرج الطالب من التطبيق ويلغي طلباته المنتظرة وجلساته القادمة.
  Future<void> setSuspended(String studentId, {required bool suspended});

  /// طلبات حالة واحدة (قيد المراجعة أو تم الحل)، الأحدث أولاً.
  Future<PageResult<AdminSupportRequestModel>> fetchSupportRequests(
    SupportReportStatus status, {
    int offset = 0,
    int limit = PageResult.size,
  });

  /// «تم الحل» برد اختياري يراه صاحبه في «بلاغاتي»، ويصله إشعار «تحديث على
  /// بلاغ».
  Future<void> resolveSupport(String requestId, {String? reply});

  /// من أكمل التسجيل، الأحدث أولاً، بالبحث ([query] اسم المستخدم أو الاسم)
  /// والشريحة.
  Future<PageResult<AdminStudentModel>> fetchStudents({
    String query = '',
    AdminStudentFilter filter = AdminStudentFilter.all,
    int offset = 0,
    int limit = PageResult.size,
  });

  Future<AdminStudentDetailsModel> fetchStudent(String studentId);

  /// المهارات المكتوبة بـ«أخرى» التي لم يراجعها المدير، الأحدث أولاً.
  Future<PageResult<AdminSkillReviewModel>> fetchSkillReviews({
    int offset = 0,
    int limit = PageResult.size,
  });

  /// تخرج من قائمة المراجعة وتبقى كما هي (تعود إن غيّر الطالب اسمها).
  Future<void> approveSkill(String skillId);

  /// يحذف مهارة مكتوبة بـ«أخرى» لا تليق (مهارات المواد لا تُحذف)، ويصل
  /// لصاحبها إشعار «حذف مهارة».
  Future<void> deleteSkill(String skillId);

  /// يمسح نبذة لا تليق، ويصل لصاحبها إشعار «حذف النبذة».
  Future<void> clearBio(String studentId);

  /// بطلب الطالب عبر الدعم.
  Future<void> setGrade(
    String studentId, {
    required EducationStage stage,
    required int grade,
  });

  Future<AdminSettingsModel> fetchSettings();

  Future<void> saveSubject(AdminSubjectDraft draft);

  Future<void> setSubjectActive(String subjectId, {required bool active});

  /// يرمي [SubjectInUseException] إن كانت في مهارات طالب (تُوقف بدلاً منه).
  Future<void> deleteSubject(String subjectId);

  Future<void> setRetention(AdminRetention retention, int days);

  /// عدد من سيصلهم إعلان بهذه الفئة.
  Future<int> countAudience(AdminAudience audience);

  /// يرسل الإعلان إشعاراً لكل طالب في فئته، ويرجع عدد من وصلهم.
  Future<int> sendAnnouncement(AdminAnnouncementDraft draft);

  /// آخر الإعلانات المرسلة، الأحدث أولاً.
  Future<List<AdminAnnouncementRecord>> fetchAnnouncementLog();
}

/// المادة في مهارات طالب فلا تُحذف حتى لا تضيع مهارته.
class SubjectInUseException implements Exception {
  const SubjectInUseException();
}
