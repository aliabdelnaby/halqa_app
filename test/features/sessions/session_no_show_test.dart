import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions.dart';
import 'package:halqa_app/features/sessions/model/chat_message_model.dart';
import 'package:halqa_app/features/sessions/model/session_cancellation_model.dart';
import 'package:halqa_app/features/sessions/model/session_model.dart';
import 'package:halqa_app/features/sessions/viewmodel/session_chat_state.dart';

void main() {
  final start = DateTime(2026, 12, 29, 16);
  final session = SessionModel(
    id: 's',
    peerName: 'فهد',
    firstSkill: 'Python',
    secondSkill: 'التصميم',
    startsAt: start,
  );

  ChatMessageModel peerAt(DateTime at) => ChatMessageModel(
    id: '${at.millisecondsSinceEpoch}',
    sender: ChatSender.peer,
    kind: ChatMessageKind.text,
    sentAt: at,
    text: 'مرحبا',
  );

  group('«زميلي لم يحضر»', () {
    test('متاح بعد 15 دقيقة فقط', () {
      final state = SessionChatState(session: session);
      expect(
        state.canReportNoShowAt(start.add(const Duration(minutes: 14))),
        isFalse,
      );
      expect(
        state.canReportNoShowAt(start.add(const Duration(minutes: 15))),
        isTrue,
      );
    });

    test('رسالة الزميل قبل البداية لا تمنعه، وبعدها تمنعه', () {
      final now = start.add(const Duration(minutes: 20));
      final before = SessionChatState(
        session: session,
        messages: [peerAt(start.subtract(const Duration(hours: 1)))],
      );
      final after = SessionChatState(
        session: session,
        messages: [peerAt(start.add(const Duration(minutes: 2)))],
      );
      expect(before.canReportNoShowAt(now), isTrue);
      expect(after.canReportNoShowAt(now), isFalse);
    });

    test('غير متاح للجلسة الملغاة أو المكتملة', () {
      final now = start.add(const Duration(minutes: 30));
      for (final status in [SessionStatus.cancelled, SessionStatus.completed]) {
        final state = SessionChatState(
          session: session.copyWith(status: status),
        );
        expect(state.canReportNoShowAt(now), isFalse);
      }
    });

    test('المخزن الوهمي يلغي الجلسة بسبب عدم الحضور', () async {
      // الجلسة الجارية الوهمية بدأت قبل 15 دقيقة بالضبط.
      final now = DateTime(2026, 12, 29, 18);
      final store = MockExchangeStore(now: () => now);
      final changed = expectLater(store.changes, emits(null));
      store.cancelNoShow(mockLiveSessionId);
      await changed;
      final cancelled = store.session(mockLiveSessionId);
      expect(cancelled.status, SessionStatus.cancelled);
      expect(cancelled.cancellation?.reason, SessionCancelReason.peerNoShow);
      expect(cancelled.isNoShow, isTrue);
    });

    test('المخزن يرفض قبل المهلة', () {
      final store = MockExchangeStore();
      final future = store.sessions.firstWhere(
        (s) =>
            s.status == SessionStatus.upcoming &&
            s.startsAt.isAfter(DateTime.now()),
      );
      expect(() => store.cancelNoShow(future.id), throwsStateError);
    });
  });
}
