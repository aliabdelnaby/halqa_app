import '../../matching/data/mock_matching_repository.dart';
import '../../matching/data/mock_student_profiles.dart';
import '../../profile/data/mock_profile_repository.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import 'exchange_requests_repository.dart';

/// طلبات وهمية: الخيارات من الحساب والزميل الوهميين، والإرسال ينجح دائماً.
class MockExchangeRequestsRepository implements ExchangeRequestsRepository {
  const MockExchangeRequestsRepository({
    this.delay = const Duration(milliseconds: 600),
  });

  final Duration delay;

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
}
