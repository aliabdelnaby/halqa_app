import '../model/session_model.dart';

/// جلسات الطالب الحالي القادمة والسابقة.
abstract interface class SessionsRepository {
  Future<List<SessionModel>> fetchSessions();

  /// يُطلق بعد تغيّر الجلسات (مثل اكتمال جلسة بالتقييم) فتعيد جلساتي التحميل.
  Stream<void> get changes;
}
