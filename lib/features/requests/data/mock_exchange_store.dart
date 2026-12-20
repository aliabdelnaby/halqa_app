import '../../sessions/data/mock_sessions.dart';
import '../../sessions/model/session_model.dart';
import '../model/exchange_request_item_model.dart';
import '../model/rejection_reason_model.dart';
import 'mock_exchange_requests.dart';

/// مخزن وهمي واحد في الذاكرة تتشاركه الطلبات والجلسات والحساب، فيظهر أثر
/// الإرسال والرد في كل الصفحات حتى يُغلق التطبيق. يُستبدل بـ Supabase.
class MockExchangeStore {
  MockExchangeStore({DateTime Function()? now}) {
    final today = (now ?? DateTime.now)();
    _incoming = mockIncomingRequests(today);
    _sent = mockSentRequests(today);
    _sessions = mockSessions(today);
  }

  late final List<ExchangeRequestItemModel> _incoming;
  late final List<ExchangeRequestItemModel> _sent;
  late final List<SessionModel> _sessions;
  var _nextId = 1;

  List<ExchangeRequestItemModel> get incoming => List.unmodifiable(_incoming);
  List<ExchangeRequestItemModel> get sent => List.unmodifiable(_sent);
  List<SessionModel> get sessions => List.unmodifiable(_sessions);

  int get pendingIncomingCount =>
      _incoming.where((r) => r.status == RequestStatus.pending).length;

  /// معرّف جديد لطلب أو جلسة تُضاف أثناء التشغيل.
  String newId(String prefix) => '$prefix-new-${_nextId++}';

  /// الطلب المرسل الجديد يظهر أول «المرسلة».
  void addSent(ExchangeRequestItemModel request) => _sent.insert(0, request);

  /// القبول يثبّت الموعد ويضيف الجلسة لجلساتي. مرسل الطلب (الزميل) يعلّم
  /// أولاً، فمهارته هي الأولى، وأهدافه تصبح أهداف الجلسة.
  void acceptIncoming(String requestId) {
    final request = _replacePending(
      requestId,
      (r) => r.copyWith(status: RequestStatus.accepted),
    );
    _sessions.add(
      SessionModel(
        id: newId('session'),
        peerName: request.peerName,
        firstSkill: request.myLearnSkill,
        secondSkill: request.myTeachSkill,
        startsAt: request.startsAt,
        goals: request.goals,
      ),
    );
  }

  void rejectIncoming(String requestId, RejectionReasonModel reason) =>
      _replacePending(
        requestId,
        (r) => r.copyWith(status: RequestStatus.rejected, rejection: reason),
      );

  /// يحدّث طلباً وارداً ينتظر الرد، ويرمي خطأً إن لم يوجد أو سبق الرد عليه.
  ExchangeRequestItemModel _replacePending(
    String requestId,
    ExchangeRequestItemModel Function(ExchangeRequestItemModel) update,
  ) {
    final index = _incoming.indexWhere(
      (r) => r.id == requestId && r.status == RequestStatus.pending,
    );
    if (index < 0) throw StateError('No pending request $requestId');
    return _incoming[index] = update(_incoming[index]);
  }
}
