import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/session_cancellation_model.dart';
import '../model/session_model.dart';
import 'sessions_repository.dart';

/// جلساتي من جدول `sessions`: القراءة من دالة `my_sessions` (الزميل والحالة
/// من وجهة نظر الطالب)، والإلغاء من دالة `cancel_session` التي تتحقق أن
/// الجلسة قادمة ولم تبدأ.
class SupabaseSessionsRepository implements SessionsRepository {
  SupabaseSessionsRepository(this._client);

  final SupabaseClient _client;
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  /// بعد التقييم من الشات (في مستودعه) تعيد جلساتي التحميل.
  void notifyChanged() => _changes.add(null);

  @override
  Future<List<SessionModel>> fetchSessions() async {
    final rows = await _client.rpc<List<dynamic>>('my_sessions');
    return [
      for (final row in rows) SessionModel.fromMap(row as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> cancelSession(
    String sessionId,
    SessionCancellationModel reason,
  ) async {
    await _client.rpc<void>(
      'cancel_session',
      params: {
        'p_session': sessionId,
        'p_reason': reason.reason.name,
        'p_note': ?reason.note,
      },
    );
    _changes.add(null);
  }
}
