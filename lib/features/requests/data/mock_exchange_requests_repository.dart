import '../../matching/data/mock_matching_repository.dart';
import '../../profile/model/weekly_availability_model.dart';
import '../../sessions/model/session_model.dart';
import '../../skills/data/mock_my_skills_store.dart';
import '../../skills/model/my_skill_model.dart';
import '../../skills/model/profile_skill_model.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_repository.dart';
import 'mock_exchange_store.dart';

/// طلبات وهمية من المخزن المشترك: الإرسال يضيف لـ«المرسلة»، والقبول يضيف
/// جلسة، والرد يبقى محفوظاً حتى يُغلق التطبيق. مهارات «أعلّمها» من [skillsStore].
class MockExchangeRequestsRepository implements ExchangeRequestsRepository {
  MockExchangeRequestsRepository({
    this.delay = const Duration(milliseconds: 600),
    MockExchangeStore? store,
    MockMySkillsStore? skillsStore,
  }) : _store = store ?? MockExchangeStore(),
       _skills = skillsStore ?? MockMySkillsStore();

  final Duration delay;
  final MockExchangeStore _store;
  final MockMySkillsStore _skills;

  static const _matching = MockMatchingRepository(delay: Duration.zero);

  @override
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId) async {
    final peer = await _matching.fetchStudentProfile(peerId);
    await Future<void>.delayed(delay);
    return ExchangeRequestOptionsModel(
      peer: peer,
      // وصف المهارة: دروسها إن كُتبت، وإلا تصنيفها.
      teachOptions: [
        for (final s in _skills.skills)
          if (s.kind == SkillKind.teach)
            ProfileSkillModel(
              title: s.subject.title,
              description: s.lessons ?? s.subject.categoryTitle ?? '',
              iconKey: s.subject.iconKey,
            ),
      ],
      learnOptions: peer.teaches,
      peerAvailability: mockPeerAvailability,
    );
  }

  /// يرمي [ExchangeConflict.scheduleConflict] إن تداخل الموعد مع جلسة قادمة.
  /// الزميل الوهمي بلا جلسات، فتكفي جلساتي.
  void _checkSchedule(DateTime startsAt) {
    final endsAt = startsAt.add(
      const Duration(minutes: ExchangeRequestModel.sessionMinutes),
    );
    final clash = _store.sessions.any(
      (s) =>
          s.status == SessionStatus.upcoming &&
          s.startsAt.isBefore(endsAt) &&
          startsAt.isBefore(s.endsAt),
    );
    if (clash) {
      throw const ExchangeConflictException(ExchangeConflict.scheduleConflict);
    }
  }

  @override
  Future<void> sendRequest(ExchangeRequestModel request) async {
    final peer = await _matching.fetchStudentProfile(request.peerId);
    await Future<void>.delayed(delay);
    // نفس شروط الخادم: طلب منتظر واحد بين الطرفين، وبلا تعارض مع جلساتي، وحتى 5 مرسلة منتظرة.
    final pendingWithPeer = [..._store.sent, ..._store.incoming].any(
      (r) =>
          r.peerName == peer.displayName && r.status == RequestStatus.pending,
    );
    if (pendingWithPeer) {
      throw const ExchangeConflictException(ExchangeConflict.duplicateRequest);
    }
    final pendingSent = _store.sent.where(
      (r) => r.status == RequestStatus.pending,
    );
    if (pendingSent.length >= ExchangeRequestModel.maxPendingSent) {
      throw const ExchangeConflictException(ExchangeConflict.tooManyPending);
    }
    _checkSchedule(request.startsAt);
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
    _checkSchedule(
      _store.incoming.firstWhere((r) => r.id == requestId).startsAt,
    );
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

  @override
  Future<void> cancelRequest(String requestId) async {
    await Future<void>.delayed(delay);
    _store.cancelSent(requestId);
  }
}

/// أوقات وهمية واحدة لكل الزملاء، حتى تظهر البطاقة في الوهمي.
final mockPeerAvailability = WeeklyAvailabilityModel({
  AvailabilitySlot(DateTime.sunday, AvailabilityPeriod.lateAfternoon),
  AvailabilitySlot(DateTime.tuesday, AvailabilityPeriod.afternoon),
  AvailabilitySlot(DateTime.tuesday, AvailabilityPeriod.evening),
  AvailabilitySlot(DateTime.thursday, AvailabilityPeriod.lateAfternoon),
});
