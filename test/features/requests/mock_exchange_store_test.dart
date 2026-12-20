import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_requests_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/requests/model/exchange_request_item_model.dart';
import 'package:halqa_app/features/requests/model/exchange_request_model.dart';
import 'package:halqa_app/features/requests/model/rejection_reason_model.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';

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
    expect(sent, hasLength(4));
    expect(sent.first.peerName, 'عمر الزهراني');
    expect(sent.first.status, RequestStatus.pending);
    expect(sent.first.myLearnSkill, 'الرياضيات والجبر');
    expect(sent.first.startsAt, startsAt);
    expect(sent.first.goals, ['الكسور']);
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
    expect(await sessions.fetchSessions(), hasLength(4));
    expect(() => requests.acceptRequest('in-2'), throwsStateError);
  });
}
