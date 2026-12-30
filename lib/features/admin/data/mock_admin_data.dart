import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../moderation/model/student_report_model.dart';
import '../../moderation/model/support_report_model.dart';
import '../../skills/model/my_skill_model.dart';
import '../model/admin_announcement_model.dart';
import '../model/admin_report_model.dart';
import '../model/admin_skill_review_model.dart';
import '../model/admin_student_details_model.dart';
import '../model/admin_student_model.dart';
import '../model/admin_subject_model.dart';
import '../model/admin_support_request_model.dart';

/// بيانات واجهة المدير الوهمية بنفس التصميم. الأوقات تُحسب من [now].
abstract final class MockAdminData {
  static const students = [
    AdminStudentModel(
      id: 'student-1',
      username: 'khaled_s',
      name: 'خالد عبدالله الشهري',
      gender: StudentGender.male,
      stage: EducationStage.intermediate,
      grade: 2,
      exchanges: 12,
    ),
    AdminStudentModel(
      id: 'student-9',
      username: 'majed_99',
      name: 'ماجد العتيبي',
      gender: StudentGender.male,
      stage: EducationStage.intermediate,
      grade: 2,
      exchanges: 6,
    ),
    AdminStudentModel(
      id: 'student-12',
      username: 'faisal_d',
      name: 'فيصل الدوسري',
      gender: StudentGender.male,
      stage: EducationStage.secondary,
      grade: 1,
      exchanges: 4,
      suspended: true,
    ),
    AdminStudentModel(
      id: 'student-20',
      username: 'noura_h',
      name: 'نورة الحربي',
      gender: StudentGender.female,
      stage: EducationStage.intermediate,
      grade: 3,
      exchanges: 9,
    ),
    AdminStudentModel(
      id: 'student-21',
      username: 'saad_m',
      name: 'سعد المطيري',
      gender: StudentGender.male,
      stage: EducationStage.intermediate,
      grade: 1,
      exchanges: 7,
    ),
  ];

  /// مهارات صفحة الطالب، و«ألعاب الفيديو» مكتوبة بـ«أخرى» فتُحذف.
  /// النبذات بمعرّف الطالب؛ من ليس هنا لم يكتب نبذة.
  static const bios = {
    'student-1': 'أحب البرمجة والرياضيات، وأشارك ما أعرفه مع زملائي بكل سرور.',
  };

  static List<AdminAnnouncementRecord> announcements(DateTime now) => [
    AdminAnnouncementRecord(
      id: 'announcement-2',
      title: 'مسابقة المهارات الشهرية',
      body: 'شارك في مسابقة هذا الشهر بإكمال تبادلين على الأقل قبل نهاية الشهر.',
      audience: const AdminAudience(stage: EducationStage.intermediate),
      recipients: 3,
      sentAt: now.subtract(const Duration(days: 2)),
    ),
    AdminAnnouncementRecord(
      id: 'announcement-1',
      title: 'مرحباً بكم في حلقة',
      body: 'نتمنى لكم تبادلات ممتعة ومفيدة، والتزموا بضوابط المنصة.',
      audience: const AdminAudience(),
      recipients: 4,
      sentAt: now.subtract(const Duration(days: 20)),
    ),
  ];

  static const teachSkills = [
    AdminStudentSkillModel(id: 'skill-1', title: 'Python'),
    AdminStudentSkillModel(id: 'skill-2', title: 'الرياضيات'),
    AdminStudentSkillModel(id: 'skill-3', title: 'ألعاب الفيديو', custom: true),
  ];
  static const learnSkills = [
    AdminStudentSkillModel(id: 'skill-4', title: 'التصميم الجرافيكي'),
  ];

  /// «مهارات للمراجعة»: «ألعاب الفيديو» نفسها في صفحة الطالب، فحذفها من
  /// القائمة يحذفها من هناك أيضاً.
  static List<AdminSkillReviewModel> skillReviews(DateTime now) => [
    AdminSkillReviewModel(
      id: 'skill-6',
      title: 'تعديل الصور',
      kind: SkillKind.learn,
      createdAt: now.subtract(const Duration(minutes: 40)),
      ownerId: 'student-9',
      ownerUsername: 'majed_99',
      ownerName: 'ماجد العتيبي',
    ),
    AdminSkillReviewModel(
      id: 'skill-3',
      title: 'ألعاب الفيديو',
      kind: SkillKind.teach,
      createdAt: now.subtract(const Duration(hours: 5)),
      ownerId: 'student-1',
      ownerUsername: 'khaled_s',
      ownerName: 'خالد عبدالله الشهري',
    ),
  ];

  static List<AdminReportModel> reports(DateTime now) => [
    AdminReportModel(
      id: 'report-1',
      reason: ReportReason.inappropriateBehavior,
      status: AdminReportStatus.open,
      createdAt: now.subtract(const Duration(hours: 2)),
      note: 'يرسل رسائل مزعجة بعد انتهاء الجلسة',
      reporterUsername: 'khaled_s',
      reportedId: 'student-9',
      reportedUsername: 'majed_99',
      reportedName: 'ماجد العتيبي',
      chatSessions: 1,
    ),
    AdminReportModel(
      id: 'report-2',
      reason: ReportReason.other,
      status: AdminReportStatus.open,
      createdAt: now.subtract(const Duration(hours: 5)),
      note: 'شارك رابطًا خارجيًا غير متعلق بموضوع الجلسة',
      reporterUsername: 'saad_m',
      reportedId: 'student-12',
      reportedUsername: 'faisal_d',
      reportedName: 'فيصل الدوسري',
      chatSessions: 2,
    ),
    AdminReportModel(
      id: 'report-3',
      reason: ReportReason.misleadingInfo,
      status: AdminReportStatus.open,
      createdAt: now.subtract(const Duration(days: 4)),
      note: 'تغيب عن موعد الجلسة المتفق عليه دون اعتذار مسبق',
      reporterUsername: 'saad_m',
      reportedId: 'student-9',
      reportedUsername: 'majed_99',
      reportedName: 'ماجد العتيبي',
    ),
    AdminReportModel(
      id: 'report-4',
      reason: ReportReason.personalDataRequest,
      status: AdminReportStatus.closed,
      createdAt: now.subtract(const Duration(days: 9)),
      closedAt: now.subtract(const Duration(days: 8)),
      reporterUsername: 'khaled_s',
      reportedId: 'student-21',
      reportedUsername: 'saad_m',
      reportedName: 'سعد المطيري',
    ),
  ];

  static List<AdminSupportRequestModel> support(DateTime now) => [
    AdminSupportRequestModel(
      id: 'support-1',
      type: SupportRequestType.inquiry,
      subject: 'أريد تغيير صفي إلى الثاني المتوسط',
      details:
          'سجلت بالخطأ في الصف الأول المتوسط عند إنشاء الحساب، وأنا حاليًا '
          'أدرس في الصف الثاني المتوسط وأرغب بتحديث بياناتي لتظهر لي '
          'الجلسات المناسبة.',
      status: SupportReportStatus.inReview,
      createdAt: now.subtract(const Duration(days: 1)),
      requesterId: 'student-21',
      requesterUsername: 'saad_m',
      requesterName: 'سعد المطيري',
    ),
    AdminSupportRequestModel(
      id: 'support-2',
      type: SupportRequestType.technicalIssue,
      subject: 'تعذر إرسال ملف ملخص الدرس في المحادثة',
      details:
          'حاولت رفع ملف PDF بحجم 4 ميجابايت داخل غرفة الجلسة لكن تظهر '
          'رسالة خطأ عند الضغط على إرسال، أرجو المساعدة قبل موعد الجلسة '
          'القادمة.',
      status: SupportReportStatus.inReview,
      createdAt: now.subtract(const Duration(days: 2)),
      requesterId: 'student-20',
      requesterUsername: 'noura_h',
      requesterName: 'نورة الحربي',
      requesterGender: StudentGender.female,
    ),
    AdminSupportRequestModel(
      id: 'support-3',
      type: SupportRequestType.inquiry,
      subject: 'كيف تُحسب نقاط التبادل؟',
      details: 'أكملت جلستين ولم تظهر النقاط في سجلي.',
      status: SupportReportStatus.resolved,
      createdAt: now.subtract(const Duration(days: 6)),
      resolvedAt: now.subtract(const Duration(days: 5)),
      reply: 'تم تحديث بياناتك، ويمكنك الآن رؤية الجلسات المناسبة.',
      requesterId: 'student-1',
      requesterUsername: 'khaled_s',
      requesterName: 'خالد عبدالله الشهري',
    ),
  ];

  static const subjects = [
    AdminSubjectModel(
      id: 'math',
      title: 'الرياضيات',
      titleEn: 'Mathematics',
      group: AdminSubjectGroup.core,
    ),
    AdminSubjectModel(
      id: 'physics',
      title: 'الفيزياء',
      titleEn: 'Physics',
      group: AdminSubjectGroup.core,
    ),
    AdminSubjectModel(
      id: 'english',
      title: 'اللغة الإنجليزية',
      titleEn: 'English Language',
      group: AdminSubjectGroup.core,
    ),
    AdminSubjectModel(
      id: 'robotics',
      title: 'الروبوتات',
      titleEn: 'Robotics',
      group: AdminSubjectGroup.elective,
    ),
    AdminSubjectModel(
      id: 'digital_design',
      title: 'التصميم الرقمي',
      titleEn: 'Digital Design',
      group: AdminSubjectGroup.elective,
      isActive: false,
    ),
  ];
}
