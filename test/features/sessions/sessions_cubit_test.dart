import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/sessions/model/session_cancellation_model.dart';
import 'package:halqa_app/features/sessions/model/session_model.dart';
import 'package:halqa_app/features/sessions/viewmodel/sessions_cubit.dart';
import 'package:halqa_app/features/sessions/viewmodel/sessions_state.dart';

void main() {
  test('يقسم الجلسات: القادمة بالأقرب أولاً والسابقة بالأحدث أولاً', () async {
    final cubit = SessionsCubit(
      MockSessionsRepository(
        delay: Duration.zero,
        store: MockExchangeStore(now: () => DateTime(2026, 12, 20, 15)),
      ),
    );
    addTearDown(cubit.close);
    await cubit.load();

    final state = cubit.state;
    expect(state.status, LoadStatus.success);
    // المنتهية بلا تقييم أولاً، ثم الجارية الآن (بدأت قبل ربع ساعة).
    expect(state.upcoming.map((s) => s.id), [
      'session-unrated',
      'session-live',
      'session-1',
      'session-2',
    ]);
    expect(state.upcoming[2].startsAt, DateTime(2026, 12, 23, 16));
    expect(state.past.map((s) => s.id), ['session-3', 'session-4']);
    expect(state.visible, state.upcoming);

    cubit.selectTab(SessionsTab.past);
    expect(cubit.state.visible, state.past);
  });

  test('المنتهية بلا تقييم تنتظر التقييم، والجارية والقادمة لا', () {
    final now = DateTime(2026, 12, 20, 15);
    SessionModel at(DateTime start) => SessionModel(
      id: 'x',
      peerName: 'p',
      firstSkill: 'a',
      secondSkill: 'b',
      startsAt: start,
    );
    expect(at(DateTime(2026, 12, 19, 17)).awaitsRatingAt(now), isTrue);
    expect(
      at(now.subtract(const Duration(minutes: 15))).awaitsRatingAt(now),
      isFalse,
    );
    expect(at(DateTime(2026, 12, 21, 17)).awaitsRatingAt(now), isFalse);
    expect(
      at(DateTime(2026, 12, 19, 17))
          .copyWith(status: SessionStatus.completed)
          .awaitsRatingAt(now),
      isFalse,
    );
  });

  group('إلغاء الجلسة', () {
    late SessionsCubit cubit;

    setUp(() async {
      cubit = SessionsCubit(
        MockSessionsRepository(
          delay: Duration.zero,
          store: MockExchangeStore(now: () => DateTime(2026, 12, 20, 15)),
        ),
      );
      await cubit.load();
    });

    tearDown(() => cubit.close());

    test('القادمة تُلغى وتنتقل للسابقة بشارة ملغاة', () async {
      await cubit.cancel(
        'session-1',
        const SessionCancellationModel(
          reason: SessionCancelReason.other,
          note: '  عندي اختبار  ',
        ),
      );
      expect(cubit.state.cancelResult, SessionCancelResult.cancelled);
      expect(cubit.state.busySessionId, isNull);
      // إعادة التحميل تصل من changes.
      await pumpEventQueue();
      expect(
        cubit.state.upcoming.map((s) => s.id),
        isNot(contains('session-1')),
      );
      final cancelled = cubit.state.past.firstWhere((s) => s.id == 'session-1');
      expect(cancelled.status, SessionStatus.cancelled);
      expect(cancelled.cancellation?.note, 'عندي اختبار');
    });

    test('«سبب آخر» بلا نص لا يُرسل', () async {
      await cubit.cancel(
        'session-1',
        const SessionCancellationModel(reason: SessionCancelReason.other),
      );
      expect(cubit.state.cancelResult, SessionCancelResult.none);
      expect(cubit.state.upcoming.map((s) => s.id), contains('session-1'));
    });

    test('الجارية لا تُلغى فتظهر رسالة فشل', () async {
      await cubit.cancel(
        'session-live',
        const SessionCancellationModel(reason: SessionCancelReason.emergency),
      );
      expect(cubit.state.cancelResult, SessionCancelResult.failed);
    });
  });
}
