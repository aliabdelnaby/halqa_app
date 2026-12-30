import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/admin_overview_model.dart';
import '../model/admin_report_model.dart';
import 'admin_repository.dart';

/// واجهة المدير من Supabase بدوال `admin_overview` و`admin_reports`
/// و`admin_close_report` و`admin_set_suspended`، وكلها تتحقق من `is_staff()`
/// على الخادم.
class SupabaseAdminRepository implements AdminRepository {
  const SupabaseAdminRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<AdminOverviewModel> fetchOverview() async {
    final map = await _client.rpc<Map<String, dynamic>?>('admin_overview');
    // null لغير المدير؛ لا يصل له التطبيق لكن نحمي القراءة.
    if (map == null) throw StateError('not_allowed');
    return AdminOverviewModel.fromMap(map);
  }

  @override
  Future<List<AdminReportModel>> fetchReports() async {
    final rows = await _client.rpc<List<dynamic>>('admin_reports');
    return [
      for (final row in rows)
        AdminReportModel.fromMap(row as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> closeReport(String reportId) =>
      _client.rpc<void>('admin_close_report', params: {'p_report': reportId});

  @override
  Future<void> setSuspended(String studentId, {required bool suspended}) =>
      _client.rpc<void>(
        'admin_set_suspended',
        params: {'p_student': studentId, 'p_suspended': suspended},
      );
}
