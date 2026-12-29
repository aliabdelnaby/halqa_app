import 'dart:async';

import '../../achievements/model/completed_exchange_model.dart';
import '../../sessions/data/mock_sessions.dart';
import '../../sessions/model/session_model.dart';
import '../../sessions/model/session_cancellation_model.dart';
import '../model/exchange_request_item_model.dart';
import '../model/rejection_reason_model.dart';
import 'mock_exchange_requests.dart';

/// مخزن وهمي واحد في الذاكرة تتشاركه الطلبات والجلسات والحساب، فيظهر أثر
/// الإرسال والرد في كل الصفحات حتى يُغلق التطبيق. يُستبدل بـ Supabase.
class MockExchangeStore {
  MockExchangeStore({DateTime Function()? now}) : _now = now ?? DateTime.now {
    final today = _now();
    _incoming = mockIncomingRequests(today);
    _sent = mockSentRequests(today);
    _sessions = mockSessions(today);
  }

  final DateTime Function() _now;
  late final List<ExchangeRequestItemModel> _incoming;
  late final List<ExchangeRequestItemModel> _sent;
  late final List<SessionModel> _sessions;
  var _nextId = 1;

  /// الطلبات بحالتها الظاهرة الآن (المنتظر الذي فات موعده منتهٍ).
  List<ExchangeRequestItemModel> get incoming => _resolved(_incoming);
  List<ExchangeRequestItemModel> get sent => _resolved(_sent);

  List<ExchangeRequestItemModel> _resolved(
    List<ExchangeRequestItemModel> list,
  ) {
    final now = _now();
    return List.unmodifiable([for (final r in list) r.resolvedAt(now)]);
  }

  List<SessionModel> get sessions => List.unmodifiable(_sessions);

  /// التبادلات التي اكتملت أثناء التشغيل (بعد التقييم)، الأحدث أولاً، فتُضاف
  /// لسجل الإنجازات ونقاط الحساب.
  List<CompletedExchangeModel> get completedExchanges =>
      List.unmodifiable(_completed);
  final _completed = <CompletedExchangeModel>[];

  /// يُطلق بعد اكتمال جلسة أو إلغائها، فتتحدث جلساتي والحساب والإنجازات.
  Stream<void> get changes => _changes.stream;
  final _changes = StreamController<void>.broadcast();

  SessionModel session(String id) => _sessions.firstWhere((s) => s.id == id);

  /// تقييم الطالب يُكمل الجلسة ويحسب التبادل في الإنجازات.
  void completeSession(String id, DateTime at) {
    final index = _sessions.indexWhere((s) => s.id == id);
    if (index < 0) throw StateError('No session $id');
    final session = _sessions[index];
    if (session.status == SessionStatus.completed) return;
    _sessions[index] = session.copyWith(status: SessionStatus.completed);
    _completed.insert(
      0,
      CompletedExchangeModel(
        id: 'done-${session.id}',
        peerUsername: session.peerUsername,
        taughtSkill: session.myTeachSkill,
        learnedSkill: session.myLearnSkill,
        completedAt: at,
      ),
    );
    _changes.add(null);
  }

  int get pendingIncomingCount =>
      incoming.where((r) => r.status == RequestStatus.pending).length;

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
        // الزميل مرسل الطلب فيعلّم أولاً.
        iTeachFirst: false,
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

  /// المرسل يلغي طلبه ما دام ينتظر رداً ولم يأتِ موعده.
  void cancelSent(String requestId) {
    final index = _sent.indexWhere(
      (r) =>
          r.id == requestId &&
          r.resolvedAt(_now()).status == RequestStatus.pending,
    );
    if (index < 0) throw StateError('No pending request $requestId');
    _sent[index] = _sent[index].copyWith(status: RequestStatus.cancelled);
  }

  /// يلغي جلسة قادمة قبل موعدها بسبب إجباري، فتنتقل للسابقة.
  void cancelSession(String id, SessionCancellationModel reason) {
    final index = _sessions.indexWhere((s) => s.id == id);
    if (index < 0 || !_sessions[index].canCancelAt(_now())) {
      throw StateError('Session $id cannot be cancelled');
    }
    _sessions[index] = _sessions[index].copyWith(
      status: SessionStatus.cancelled,
      cancellation: reason,
    );
    _changes.add(null);
  }

  /// «زميلي لم يحضر»: تُلغى الجلسة بلا نقاط بعد مهلة الانتظار.
  void cancelNoShow(String id) {
    final index = _sessions.indexWhere((s) => s.id == id);
    if (index < 0 || !_sessions[index].noShowAllowedAt(_now())) {
      throw StateError('No-show not allowed for $id');
    }
    _sessions[index] = _sessions[index].copyWith(
      status: SessionStatus.cancelled,
      cancellation: const SessionCancellationModel(
        reason: SessionCancelReason.peerNoShow,
      ),
    );
    _changes.add(null);
  }

  /// يحدّث طلباً وارداً ينتظر الرد، ويرمي خطأً إن لم يوجد أو سبق الرد عليه.
  ExchangeRequestItemModel _replacePending(
    String requestId,
    ExchangeRequestItemModel Function(ExchangeRequestItemModel) update,
  ) {
    final index = _incoming.indexWhere(
      (r) =>
          r.id == requestId &&
          r.resolvedAt(_now()).status == RequestStatus.pending,
    );
    if (index < 0) throw StateError('No pending request $requestId');
    return _incoming[index] = update(_incoming[index]);
  }
}
