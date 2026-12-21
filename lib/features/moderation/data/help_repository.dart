import '../model/help_faq.dart';
import '../model/support_report_model.dart';

/// محتوى صفحة المساعدة والأمان: الأسئلة الشائعة، وبلاغات الطالب، وإرسال
/// طلب جديد لفريق الدعم.
abstract interface class HelpRepository {
  Future<List<HelpFaq>> fetchFaqs();

  /// الأحدث أولاً.
  Future<List<SupportReportModel>> fetchMyReports();

  /// يرجع البلاغ بعد حفظه (بحالة «قيد المراجعة»).
  Future<SupportReportModel> submitRequest({
    required SupportRequestType type,
    required String subject,
    required String details,
  });
}
