import '../model/session_cancellation_model.dart';
import '../model/session_model.dart';

/// جلسات الطالب الحالي القادمة والسابقة.
abstract interface class SessionsRepository {
  Future<List<SessionModel>> fetchSessions();

  /// يُطلق بعد تغيّر الجلسات (اكتمال جلسة بالتقييم أو إلغاؤها) فتعيد جلساتي التحميل.
  Stream<void> get changes;

  /// إلغاء جلسة قادمة قبل موعدها بسبب إجباري. يرمي خطأً إن بدأت.
  Future<void> cancelSession(String sessionId, SessionCancellationModel reason);
}
