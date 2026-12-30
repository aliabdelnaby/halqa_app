import '../model/admin_overview_model.dart';
import '../model/admin_report_model.dart';

/// واجهة المدير: أرقام الرئيسية، وبلاغات الطلاب ومراجعتها، وإيقاف الحساب أو
/// إعادته. للمدير وحده (الخادم يرفض غيره).
abstract interface class AdminRepository {
  Future<AdminOverviewModel> fetchOverview();

  /// المفتوحة والمغلقة، الأحدث أولاً.
  Future<List<AdminReportModel>> fetchReports();

  Future<void> closeReport(String reportId);

  /// الإيقاف يُخرج الطالب من التطبيق ويلغي طلباته المنتظرة وجلساته القادمة.
  Future<void> setSuspended(String studentId, {required bool suspended});
}
