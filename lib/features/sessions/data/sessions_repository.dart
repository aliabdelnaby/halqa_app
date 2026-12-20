import '../model/session_model.dart';

/// جلسات الطالب الحالي القادمة والسابقة.
abstract interface class SessionsRepository {
  Future<List<SessionModel>> fetchSessions();
}
