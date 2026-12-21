import '../model/help_faq.dart';
import '../model/support_report_model.dart';
import 'help_repository.dart';
import 'mock_support_reports.dart';

/// بلاغات وهمية في الذاكرة حتى يُغلق التطبيق، والطلب المرسل يُضاف أولها
/// بحالة «قيد المراجعة» (لا مراجعة حقيقية).
class MockHelpRepository implements HelpRepository {
  MockHelpRepository({
    this.delay = const Duration(milliseconds: 500),
    List<SupportReportModel>? reports,
  }) : _items = reports;

  final Duration delay;

  /// تُبنى عند أول تحميل حتى تُحسب أوقاتها من لحظته.
  List<SupportReportModel>? _items;
  var _nextId = 0;

  List<SupportReportModel> get _list =>
      _items ??= mockSupportReports(DateTime.now());

  @override
  Future<List<HelpFaq>> fetchFaqs() async {
    await Future<void>.delayed(delay);
    return HelpFaq.values;
  }

  @override
  Future<List<SupportReportModel>> fetchMyReports() async {
    await Future<void>.delayed(delay);
    return List.unmodifiable(_list);
  }

  @override
  Future<SupportReportModel> submitRequest({
    required SupportRequestType type,
    required String subject,
    required String details,
  }) async {
    await Future<void>.delayed(delay);
    final report = SupportReportModel(
      id: 'new-${_nextId++}',
      type: type,
      subject: subject,
      details: details,
      createdAt: DateTime.now(),
    );
    _items = [report, ..._list];
    return report;
  }
}
