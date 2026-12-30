import '../../auth/model/student_profile_model.dart';
import '../../sessions/model/chat_message_model.dart';
import '../model/admin_overview_model.dart';
import '../model/admin_report_chats_model.dart';
import '../model/admin_report_model.dart';
import '../model/admin_settings_model.dart';
import '../model/admin_student_details_model.dart';
import '../model/admin_student_model.dart';
import '../model/admin_subject_model.dart';
import '../model/admin_support_request_model.dart';

/// واجهة المدير: الأرقام، والبلاغات وطلبات الدعم، والطلاب، والمواد ومدد
/// الاحتفاظ. للمدير وحده (الخادم يرفض غيره).
abstract interface class AdminRepository {
  /// يُطلق بعد إغلاق بلاغ أو حل طلب دعم، فيتحدث عدّاد تبويب البلاغات.
  Stream<void> get changes;

  Future<AdminOverviewModel> fetchOverview();

  /// المفتوحة والمغلقة، الأحدث أولاً.
  Future<List<AdminReportModel>> fetchReports();

  Future<void> closeReport(String reportId);

  /// طرفا البلاغ وجلساتهما التي فيها رسائل، أياً كان مكان البلاغ.
  Future<AdminReportChatsModel> fetchReportChats(String reportId);

  /// رسائل جلسة من جلسات البلاغ، الأقدم أولاً: صاحب البلاغ «me» والمُبلَّغ
  /// عنه «peer».
  Future<List<ChatMessageModel>> fetchReportMessages(
    String reportId,
    String sessionId,
  );

  /// الإيقاف يُخرج الطالب من التطبيق ويلغي طلباته المنتظرة وجلساته القادمة.
  Future<void> setSuspended(String studentId, {required bool suspended});

  /// قيد المراجعة وتم الحل، الأحدث أولاً.
  Future<List<AdminSupportRequestModel>> fetchSupportRequests();

  /// «تم الحل» برد اختياري يراه صاحبه في «بلاغاتي»، ويصله إشعار «تحديث على
  /// بلاغ».
  Future<void> resolveSupport(String requestId, {String? reply});

  /// من أكمل التسجيل، الأحدث أولاً.
  Future<List<AdminStudentModel>> fetchStudents();

  Future<AdminStudentDetailsModel> fetchStudent(String studentId);

  /// يحذف مهارة مكتوبة بـ«أخرى» لا تليق (مهارات المواد لا تُحذف).
  Future<void> deleteSkill(String skillId);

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
}

/// المادة في مهارات طالب فلا تُحذف حتى لا تضيع مهارته.
class SubjectInUseException implements Exception {
  const SubjectInUseException();
}
