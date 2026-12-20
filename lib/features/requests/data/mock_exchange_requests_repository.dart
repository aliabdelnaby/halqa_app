import '../../matching/data/mock_matching_repository.dart';
import '../../matching/data/mock_student_profiles.dart';
import '../../profile/data/mock_profile_repository.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_repository.dart';
import 'mock_exchange_requests.dart';

/// طلبات وهمية: الخيارات من الحساب والزميل الوهميين، والإرسال والرد ينجحان
/// دائماً. الرد لا يُحفظ، فتعود القوائم لحالتها عند فتح الصفحة من جديد.
class MockExchangeRequestsRepository implements ExchangeRequestsRepository {
  const MockExchangeRequestsRepository({
    this.delay = const Duration(milliseconds: 600),
    this.now,
  });

  final Duration delay;

  /// ساعة قابلة للتثبيت في الاختبارات؛ المواعيد الوهمية تُحسب منها.
  final DateTime Function()? now;

  DateTime get _now => (now ?? DateTime.now)();

  @override
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId) async {
    const instant = Duration.zero;
    final (account, peer) = await (
      const MockProfileRepository(delay: instant).fetchCurrentAccount(),
      const MockMatchingRepository(delay: instant).fetchStudentProfile(peerId),
    ).wait;
    await Future<void>.delayed(delay);
    return ExchangeRequestOptionsModel(
      peer: peer,
      teachOptions: [for (final s in account.teachSkills) mockSkillDetails[s]!],
      learnOptions: peer.teaches,
    );
  }

  @override
  Future<void> sendRequest(ExchangeRequestModel request) =>
      Future<void>.delayed(delay);

  @override
  Future<List<ExchangeRequestItemModel>> fetchIncoming() async {
    await Future<void>.delayed(delay);
    return mockIncomingRequests(_now);
  }

  @override
  Future<List<ExchangeRequestItemModel>> fetchSent() async {
    await Future<void>.delayed(delay);
    return mockSentRequests(_now);
  }

  @override
  Future<void> acceptRequest(String requestId) => Future<void>.delayed(delay);

  @override
  Future<void> rejectRequest(String requestId, RejectionReasonModel reason) =>
      Future<void>.delayed(delay);
}
