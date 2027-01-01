import '../../../core/utils/paged_items.dart';
import '../../requests/data/mock_exchange_store.dart';
import '../model/chat_contact_filter.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import '../model/session_rating_model.dart';
import 'mock_session_messages.dart';
import 'session_room_repository.dart';

/// شات وهمي في الذاكرة من المخزن المشترك. الزميل لا يرد، فتظهر الرسائل
/// الأولى وما يرسله الطالب فقط حتى يُغلق التطبيق. يُستبدل بـ Supabase
/// (Realtime للرسائل وStorage للمرفقات).
class MockSessionRoomRepository implements SessionRoomRepository {
  MockSessionRoomRepository({
    this.delay = const Duration(milliseconds: 500),
    MockExchangeStore? store,
  }) : _store = store ?? MockExchangeStore();

  final Duration delay;
  final MockExchangeStore _store;
  final _messages = <String, List<ChatMessageModel>>{};
  var _nextId = 1;

  List<ChatMessageModel> _of(SessionModel session) =>
      // نسخة قابلة للإضافة: الجلسة بلا رسائل ترجع قائمة ثابتة.
      _messages.putIfAbsent(
        session.id,
        () => [...mockSessionMessages(session)],
      );

  @override
  Future<SessionModel> fetchSession(String sessionId) async {
    await Future<void>.delayed(delay);
    return _store.session(sessionId);
  }

  @override
  Future<PageResult<ChatMessageModel>> fetchMessages(
    String sessionId, {
    DateTime? before,
    int limit = ChatMessageModel.pageSize,
  }) async {
    await Future<void>.delayed(delay);
    final older = [
      for (final m in _of(_store.session(sessionId)))
        if (before == null || m.sentAt.isBefore(before)) m,
    ];
    return PageResult(
      older.skip(older.length > limit ? older.length - limit : 0).toList(),
      hasMore: older.length > limit,
    );
  }

  // الزميل لا يرد في الوهمي.
  @override
  Stream<ChatMessageModel> watchMessages(String sessionId) =>
      const Stream.empty();

  @override
  Future<ChatMessageModel> sendMessage(
    String sessionId, {
    required ChatMessageKind kind,
    String text = '',
    ChatAttachmentModel? attachment,
  }) async {
    final session = _store.session(sessionId);
    if (session.phaseAt(DateTime.now()) == SessionRoomPhase.closed) {
      throw StateError('Chat $sessionId is closed');
    }
    if (kind == ChatMessageKind.text &&
        ChatContactFilter.hasContactInfo(text)) {
      throw const ContactNotAllowedException();
    }
    // القاعدة نفسها في مشغّل limit_early_messages على الخادم.
    if (kind != ChatMessageKind.screenshot &&
        session.isEarlyAt(DateTime.now())) {
      if (kind != ChatMessageKind.text) {
        throw const EarlyChatLimitException(textOnly: true);
      }
      final sent = _of(session)
          .where(
            (m) =>
                m.isMine &&
                m.kind != ChatMessageKind.screenshot &&
                m.sentAt.isBefore(session.writingOpensAt),
          )
          .length;
      if (sent >= SessionModel.earlyMessagesLimit) {
        throw const EarlyChatLimitException();
      }
    }
    final message = ChatMessageModel(
      id: '$sessionId-new-${_nextId++}',
      sender: ChatSender.me,
      kind: kind,
      sentAt: DateTime.now(),
      text: text,
      attachment: attachment,
    );
    _of(session).add(message);
    return message;
  }

  @override
  Future<void> rateSession(String sessionId, SessionRatingModel rating) async {
    await Future<void>.delayed(delay);
    _store.completeSession(sessionId, DateTime.now());
  }

  @override
  Future<void> reportNoShow(String sessionId) async {
    await Future<void>.delayed(delay);
    final peerWrote = _of(_store.session(sessionId)).any(
      (m) =>
          m.sender == ChatSender.peer &&
          !m.sentAt.isBefore(_store.session(sessionId).startsAt),
    );
    if (peerWrote) throw StateError('Peer attended ');
    _store.cancelNoShow(sessionId);
  }

  /// لا مدير في الوهمي.
  @override
  Future<void> logContactAttempt() async {}
}
