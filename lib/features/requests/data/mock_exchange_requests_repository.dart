import '../../matching/data/mock_matching_repository.dart';
import '../../matching/data/mock_student_profiles.dart';
import '../../profile/data/mock_profile_repository.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_repository.dart';
import 'mock_exchange_store.dart';

/// طلبات وهمية من المخزن المشترك: الإرسال يضيف لـ«المرسلة»، والقبول يضيف
/// جلسة، والرد يبقى محفوظاً حتى يُغلق التطبيق.
class MockExchangeRequestsRepository implements ExchangeRequestsRepository {
  MockExchangeRequestsRepository({
    this.delay = const Duration(milliseconds: 600),
    MockExchangeStore? store,
  }) : _store = store ?? MockExchangeStore();

  final Duration delay;
  final MockExchangeStore _store;

  static const _matching = MockMatchingRepository(delay: Duration.zero);

  @override
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId) async {
    final (account, peer) = await (
      const MockProfileRepository(delay: Duration.zero).fetchCurrentAccount(),
      _matching.fetchStudentProfile(peerId),
    ).wait;
    await Future<void>.delayed(delay);
    return ExchangeRequestOptionsModel(
      peer: peer,
      teachOptions: [for (final s in account.teachSkills) mockSkillDetails[s]!],
      learnOptions: peer.teaches,
    );
  }

  @override
  Future<void> sendRequest(ExchangeRequestModel request) async {
    final peer = await _matching.fetchStudentProfile(request.peerId);
    await Future<void>.delayed(delay);
    _store.addSent(
      ExchangeRequestItemModel(
        id: _store.newId('out'),
        direction: RequestDirection.sent,
        peerName: peer.displayName,
        peerStage: peer.stage,
        peerGrade: peer.grade,
        myTeachSkill: request.teachSkill,
        myLearnSkill: request.learnSkill,
        startsAt: request.startsAt,
        goals: request.goals,
      ),
    );
  }

  @override
  Future<List<ExchangeRequestItemModel>> fetchIncoming() async {
    await Future<void>.delayed(delay);
    return _store.incoming;
  }

  @override
  Future<List<ExchangeRequestItemModel>> fetchSent() async {
    await Future<void>.delayed(delay);
    return _store.sent;
  }

  @override
  Future<void> acceptRequest(String requestId) async {
    await Future<void>.delayed(delay);
    _store.acceptIncoming(requestId);
  }

  @override
  Future<void> rejectRequest(
    String requestId,
    RejectionReasonModel reason,
  ) async {
    await Future<void>.delayed(delay);
    _store.rejectIncoming(requestId, reason);
  }
}
