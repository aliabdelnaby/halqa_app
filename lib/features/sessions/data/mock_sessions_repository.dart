import '../../requests/data/mock_exchange_store.dart';
import '../model/session_cancellation_model.dart';
import '../model/session_model.dart';
import 'sessions_repository.dart';

/// جلسات وهمية من المخزن المشترك، فتظهر فيها الطلبات المقبولة حديثاً.
class MockSessionsRepository implements SessionsRepository {
  MockSessionsRepository({
    this.delay = const Duration(milliseconds: 600),
    MockExchangeStore? store,
  }) : _store = store ?? MockExchangeStore();

  final Duration delay;
  final MockExchangeStore _store;

  @override
  Stream<void> get changes => _store.changes;

  @override
  Future<List<SessionModel>> fetchSessions() async {
    await Future<void>.delayed(delay);
    return _store.sessions;
  }

  @override
  Future<void> cancelSession(
    String sessionId,
    SessionCancellationModel reason,
  ) async {
    await Future<void>.delayed(delay);
    _store.cancelSession(sessionId, reason);
  }
}
