import '../features/auth/model/legal_document.dart';
import '../features/moderation/model/help_faq.dart';
import '../features/skills/model/my_skill_model.dart';

/// أسماء المسارات في مكان واحد.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  /// بوابة الدخول: الاختيار بين تسجيل الدخول وإنشاء حساب.
  static const String authGateway = '/welcome';
  static const String login = '/login';

  /// خطوات استعادة الحساب بالترتيب.
  static const String recoverAccount = '/recover';
  static const String recoveryCode = '/recover/code';
  static const String resetPassword = '/recover/reset';
  static const String recoverySuccess = '/recover/success';

  /// خطوات إنشاء الحساب بالترتيب.
  static const String register = '/register';
  static const String registerCode = '/register/code';
  static const String registerVerified = '/register/verified';
  static const String registerProfile = '/register/profile';
  static const String registerConsents = '/register/consents';
  static const String registerSuccess = '/register/success';

  /// تبويبات التطبيق بعد الدخول، بترتيب شريط التنقل.
  static const String home = '/home';
  static const String skills = '/skills';

  /// إضافة مهارة وتعديلها، فوق شريط التنقل كما في التصميم.
  static const String skillAddPattern = 'add';
  static const String skillEditPattern = 'edit/:subjectId';
  static String skillAdd(SkillKind kind) => '$skills/add?kind=${kind.name}';
  static String skillEdit(String subjectId) => '$skills/edit/$subjectId';

  static const String matches = '/matches';

  /// تفاصيل تطابق داخل تبويب التطابقات.
  static const String matchDetailsPattern = 'match/:id';
  static String matchDetails(String id) => '$matches/match/$id';

  /// الملف العام لطالب داخل تبويب التطابقات (يبقى شريط التنقل ظاهراً).
  static const String studentProfilePattern = 'student/:id';
  static String studentProfile(String id) => '$matches/student/$id';

  /// إرسال طلب تبادل للطالب نفسه (فرعي من ملفه).
  static const String exchangeRequestPattern = 'request';
  static String exchangeRequest(String id) => '${studentProfile(id)}/request';

  static const String achievements = '/achievements';

  /// «الأوسمة وسجل النقاط» داخل تبويب إنجازاتي، ومع [points] يُفتح على السجل.
  static const String achievementsBadgesPattern = 'badges';
  static String achievementsBadges({bool points = false}) =>
      '$achievements/badges${points ? '?tab=points' : ''}';

  static const String account = '/account';
  static const String accountSettings = '/account/settings';

  /// تعديل الملف الشخصي فوق شريط التنقل (من حسابي والإعدادات).
  static const String profileEditPattern = 'edit';
  static const String profileEdit = '/account/edit';

  /// تغيير كلمة المرور فوق تعديل الملف.
  static const String changePasswordPattern = 'password';
  static const String changePassword = '/account/edit/password';

  /// إكمال الملف والأوقات المتاحة فوق شريط التنقل (من حسابي).
  static const String profileCompletionPattern = 'complete';
  static const String profileCompletion = '/account/complete';

  /// تغيير البريد فوق شريط التنقل (من الإعدادات).
  static const String changeEmail = '/account/settings/email';

  /// الطلاب المحظورون وإلغاء الحظر (من الإعدادات).
  static const String blockedStudents = '/account/settings/blocked';

  /// طلبات التبادل الواردة والمرسلة، وجلساتي (داخل فرع حسابي).
  static const String accountRequests = '/account/requests';

  /// طلبات التبادل، ومع [sent] تُفتح على «المرسلة».
  static String exchangeRequests({bool sent = false}) =>
      '$accountRequests${sent ? '?tab=sent' : ''}';
  static const String accountSessions = '/account/sessions';

  /// شات الجلسة وتقييمها فوق شريط التنقل (من جلساتي).
  static const String sessionChatPattern = ':sessionId/chat';
  static const String sessionRatingPattern = ':sessionId/rate';
  static String sessionChat(String id) => '$accountSessions/$id/chat';
  static String sessionRating(String id) => '$accountSessions/$id/rate';

  /// الإشعارات فوق شريط التنقل، تُفتح من جرس أي تبويب.
  static const String notifications = '/notifications';

  /// واجهة المدير بتبويباتها الأربعة، يدخلها حساب role = admin بدل تبويبات
  /// الطالب.
  static const String adminHome = '/admin/home';
  static const String adminStudents = '/admin/students';
  static const String adminReports = '/admin/reports';
  static const String adminSettings = '/admin/settings';

  /// صفحة المواد فوق الشريط، من الإعدادات.
  /// «التنبيهات» فوق شريط التنقل، من جرس رئيسية المدير.
  static const String adminAlertsPattern = 'alerts';
  static const String adminAlerts = '$adminHome/alerts';

  static const String adminSubjectsPattern = 'subjects';
  static const String adminSubjects = '$adminSettings/subjects';

  /// «إرسال إعلان» فوق الشريط، من الإعدادات.
  static const String adminAnnouncementPattern = 'announcement';
  static const String adminAnnouncement = '$adminSettings/announcement';

  /// تغيير كلمة مرور المدير فوق الشريط، من الإعدادات.
  static const String adminPassword = '$adminSettings/$changePasswordPattern';

  /// طلبات الدعم و«مهارات للمراجعة» في تبويب البلاغات، والموقوفون في تبويب
  /// الطلاب.
  static const String adminSupport = '$adminReports?section=support';
  static const String adminSkillReviews = '$adminReports?section=skills';
  static const String adminSuspendedStudents =
      '$adminStudents?filter=suspended';

  /// بيانات طالب فوق شريط التنقل.
  static const String adminStudentPattern = ':studentId';
  static String adminStudent(String id) => '$adminStudents/$id';

  /// محادثة بلاغ فوق شريط التنقل.
  static const String adminReportChatPattern = 'chat/:reportId';
  static String adminReportChat(String id) => '$adminReports/chat/$id';

  /// المساعدة والأمان فوق شريط التنقل، تُفتح من حسابي والإعدادات.
  static const String help = '/help';

  /// المساعدة مفتوحة على تبويب محدد (مثل «الإبلاغ والدعم» من تعديل الملف).
  static String helpTab(HelpTab tab) => '$help?tab=${tab.name}';

  /// صفحة وثيقة قانونية، والجزء الأخير اسم الوثيقة (terms، privacy...).
  static const String legalDocumentPattern = '/legal/:document';
  static String legalDocument(LegalDocument document) =>
      '/legal/${document.name}';
}
