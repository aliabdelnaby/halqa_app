import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/requests/data/exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/requests/model/exchange_request_item_model.dart';
import 'package:halqa_app/features/requests/model/exchange_request_model.dart';
import 'package:halqa_app/features/requests/model/rejection_reason_model.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/sessions/model/session_cancellation_model.dart';
import 'package:halqa_app/features/sessions/model/session_model.dart';

/// المخزن المشترك يربط الطلبات والجلسات وعدّاد الحساب.
void main() {
  late MockExchangeStore store;
  late MockExchangeRequestsRepository requests;
  late MockSessionsRepository sessions;
  late MockProfileRepository profile;

  setUp(() {
    store = MockExchangeStore(now: () => DateTime(2026, 12, 20, 15));
    requests = MockExchangeRequestsRepository(
      delay: Duration.zero,
      store: store,
    );
    sessions = MockSessionsRepository(delay: Duration.zero, store: store);
    profile = MockProfileRepository(delay: Duration.zero, store: store);
  });

  test('الطلب المرسل يظهر أول المرسلة باسم الزميل ومرحلته', () async {
    final startsAt = DateTime(2026, 12, 25, 18);
    await requests.sendRequest(
      ExchangeRequestModel(
        peerId: 'mock-5',
        teachSkill: 'العلوم',
        learnSkill: 'الرياضيات والجبر',
        startsAt: startsAt,
        goals: const ['الكسور'],
      ),
    );
    final sent = await requests.fetchSent();
    expect(sent, hasLength(5));
    expect(sent.first.peerName, 'عمر الزهراني');
    expect(sent.first.status, RequestStatus.pending);
    expect(sent.first.myLearnSkill, 'الرياضيات والجبر');
    expect(sent.first.startsAt, startsAt);
    expect(sent.first.goals, ['الكسور']);
  });

  ExchangeRequestModel requestAt(DateTime startsAt) => ExchangeRequestModel(
    peerId: 'mock-5',
    teachSkill: 'العلوم',
    learnSkill: 'الرياضيات والجبر',
    startsAt: startsAt,
    goals: const ['الكسور'],
  );

  test('لا طلب ثانٍ للزميل نفسه وطلبه الأول ينتظر الرد', () async {
    await requests.sendRequest(requestAt(DateTime(2026, 12, 25, 18)));
    expect(
      () => requests.sendRequest(requestAt(DateTime(2026, 12, 26, 18))),
      throwsA(
        isA<ExchangeConflictException>().having(
          (e) => e.conflict,
          'conflict',
          ExchangeConflict.duplicateRequest,
        ),
      ),
    );
  });

  test('لا طلب جديد ولدى المرسل 5 طلبات منتظرة', () async {
    final sample = store.sent.first;
    var i = 0;
    while (store.sent.where((r) => r.status == RequestStatus.pending).length <
        ExchangeRequestModel.maxPendingSent) {
      store.addSent(
        ExchangeRequestItemModel(
          id: 'extra-${i++}',
          direction: RequestDirection.sent,
          peerName: 'زميل $i',
          peerStage: sample.peerStage,
          peerGrade: sample.peerGrade,
          myTeachSkill: 'العلوم',
          myLearnSkill: 'الفيزياء',
          startsAt: DateTime(2026, 12, 28, 18),
          goals: const ['هدف'],
        ),
      );
    }
    expect(
      () => requests.sendRequest(requestAt(DateTime(2026, 12, 25, 18))),
      throwsA(
        isA<ExchangeConflictException>().having(
          (e) => e.conflict,
          'conflict',
          ExchangeConflict.tooManyPending,
        ),
      ),
    );
  });

  test('لا طلب في موعد يتداخل مع جلسة قادمة', () async {
    final upcoming = (await sessions.fetchSessions()).firstWhere(
      (s) => s.status == SessionStatus.upcoming,
    );
    expect(
      () => requests.sendRequest(
        requestAt(upcoming.startsAt.add(const Duration(minutes: 30))),
      ),
      throwsA(
        isA<ExchangeConflictException>().having(
          (e) => e.conflict,
          'conflict',
          ExchangeConflict.scheduleConflict,
        ),
      ),
    );
  });

  test('القبول يضيف جلسة يبدأ فيها المرسل، وينقص عدّاد الحساب', () async {
    expect((await profile.fetchCurrentAccount()).incomingRequestsCount, 2);
    await requests.acceptRequest('in-1');

    final accepted = (await requests.fetchIncoming()).first;
    expect(accepted.status, RequestStatus.accepted);
    final added = (await sessions.fetchSessions()).last;
    expect(added.peerName, 'عبدالرحمن القحطاني');
    expect(added.firstSkill, 'التصميم الجرافيكي');
    expect(added.secondSkill, 'برمجة Python');
    expect(added.startsAt, accepted.startsAt);
    // أهداف المرسل تصبح أهداف الجلسة.
    expect(added.goals, accepted.goals);
    expect(added.goals, isNotEmpty);
    expect((await profile.fetchCurrentAccount()).incomingRequestsCount, 1);
  });

  test('الرفض يحفظ السبب، ولا رد ثانٍ على الطلب نفسه', () async {
    const reason = RejectionReasonModel(
      reason: RejectionReason.scheduleNotSuitable,
    );
    await requests.rejectRequest('in-2', reason);
    final rejected = (await requests.fetchIncoming()).last;
    expect(rejected.status, RequestStatus.rejected);
    expect(rejected.rejection, reason);
    expect(await sessions.fetchSessions(), hasLength(6));
    expect(() => requests.acceptRequest('in-2'), throwsStateError);
  });

  test('المنتظر الذي فات موعده يظهر منتهياً، ولا يُقبل ولا يُلغى', () async {
    final sent = await requests.fetchSent();
    expect(
      sent.firstWhere((r) => r.id == 'out-4').status,
      RequestStatus.expired,
    );
    expect(() => store.cancelSent('out-4'), throwsStateError);
  });

  test('إلغاء طلب مرسل منتظر يحفظ حالته', () async {
    await requests.cancelRequest('out-1');
    final sent = await requests.fetchSent();
    expect(
      sent.firstWhere((r) => r.id == 'out-1').status,
      RequestStatus.cancelled,
    );
    // لا إلغاء ثانٍ.
    expect(() => store.cancelSent('out-1'), throwsStateError);
  });

  test(
    'إلغاء جلسة قادمة ينقلها للملغاة ويطلق التغيير، والجارية لا تُلغى',
    () async {
      final changed = expectLater(sessions.changes, emits(null));
      const reason = SessionCancellationModel(
        reason: SessionCancelReason.emergency,
      );
      await sessions.cancelSession('session-1', reason);
      await changed;
      final cancelled = store.session('session-1');
      expect(cancelled.status, SessionStatus.cancelled);
      expect(cancelled.cancellation, reason);
      expect(
        cancelled.phaseAt(DateTime(2026, 12, 20, 15)),
        SessionRoomPhase.closed,
      );
      // الجارية بدأت قبل ربع ساعة.
      expect(
        () => store.cancelSession('session-live', reason),
        throwsStateError,
      );
    },
  );
}
