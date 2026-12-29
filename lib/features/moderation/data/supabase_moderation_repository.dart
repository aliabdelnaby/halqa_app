import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/blocked_student_model.dart';
import '../model/student_report_model.dart';
import 'moderation_repository.dart';

/// الحظر في جدول `blocks` (السياسات تخفي الطرفين عن بعضهما فوراً)، والبلاغ
/// إدراج في `student_reports` يراجعه المدير، وقائمة المحظورين من دالة
/// `my_blocked_students` لأن ملف المحظور لا يُقرأ مباشرة.
class SupabaseModerationRepository implements ModerationRepository {
  SupabaseModerationRepository(this._client);

  final SupabaseClient _client;
  final _changes = StreamController<void>.broadcast();

  /// يُطلق بعد كل حظر أو إلغاء حظر فيعيد التطابق تحميله.
  Stream<void> get changes => _changes.stream;

  String get _uid => _client.auth.currentUser!.id;

  @override
  Future<void> reportStudent(
    String studentId,
    StudentReportModel report,
  ) async {
    final note = report.note?.trim();
    await _client.from('student_reports').insert({
      'reporter_id': _uid,
      'reported_id': studentId,
      'reason': report.reason.name,
      // الخادم يشترط نصاً مع «أخرى» فقط.
      'note': report.reason == ReportReason.other ? note : null,
    });
  }

  @override
  Future<void> blockStudent(BlockedStudentModel student) async {
    // الحظر المكرر لا يفشل: يكفي أن يبقى محظوراً.
    await _client.from('blocks').upsert({
      'blocker_id': _uid,
      'blocked_id': student.id,
    }, ignoreDuplicates: true);
    _changes.add(null);
  }

  @override
  Future<void> unblockStudent(String studentId) async {
    await _client
        .from('blocks')
        .delete()
        .eq('blocker_id', _uid)
        .eq('blocked_id', studentId);
    _changes.add(null);
  }

  @override
  Future<List<BlockedStudentModel>> fetchBlocked() async {
    final rows = await _client.rpc<List<dynamic>>('my_blocked_students');
    return [
      for (final row in rows)
        BlockedStudentModel.fromMap(row as Map<String, dynamic>),
    ];
  }
}
