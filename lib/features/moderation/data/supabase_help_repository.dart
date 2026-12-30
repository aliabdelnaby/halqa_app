import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/help_faq.dart';
import '../model/support_report_model.dart';
import 'help_repository.dart';

/// «بلاغاتي» وطلبات الدعم من جدول `support_requests`: الطالب يرسل ويقرأ
/// طلباته، والمدير يحلّها من واجهة المدير برد اختياري. الأسئلة الشائعة
/// نصوص ثابتة في ملفات الترجمة.
class SupabaseHelpRepository implements HelpRepository {
  SupabaseHelpRepository(this._client);

  final SupabaseClient _client;

  static const String _columns =
      'id, type, subject, details, status, created_at, admin_reply';

  @override
  Future<List<HelpFaq>> fetchFaqs() async => HelpFaq.values;

  @override
  Future<List<SupportReportModel>> fetchMyReports() async {
    final rows = await _client
        .from('support_requests')
        .select(_columns)
        .order('created_at', ascending: false);
    return [for (final row in rows) _report(row)];
  }

  @override
  Future<SupportReportModel> submitRequest({
    required SupportRequestType type,
    required String subject,
    required String details,
  }) async {
    final row = await _client
        .from('support_requests')
        .insert({
          'requester_id': _client.auth.currentUser!.id,
          'type': type.name,
          'subject': subject.trim(),
          'details': details.trim(),
        })
        .select(_columns)
        .single();
    return _report(row);
  }

  /// الوقت يصل بتوقيت UTC، والواجهة تعرضه بتوقيت الجهاز.
  static SupportReportModel _report(Map<String, dynamic> row) =>
      SupportReportModel.fromMap({
        ...row,
        'created_at': DateTime.parse(row['created_at'] as String)
            .toLocal()
            .toIso8601String(),
      });
}
