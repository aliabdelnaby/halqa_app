import 'package:supabase_flutter/supabase_flutter.dart';

import '../../matching/data/matching_repository.dart';
import '../../profile/model/weekly_availability_model.dart';
import '../../skills/data/subject_catalog.dart';
import '../../skills/model/profile_skill_model.dart';
import '../model/exchange_request_item_model.dart';
import '../model/exchange_request_model.dart';
import '../model/exchange_request_options_model.dart';
import '../model/rejection_reason_model.dart';
import 'exchange_requests_repository.dart';

/// طلبات التبادل من جدول `exchange_requests`. الإرسال إدراج يتحقق منه مشغّل
/// على الخادم (الجنس والمرحلة والحظر والموعد)، والقراءة من دالة
/// `my_exchange_requests`، والرد والإلغاء من دالتي `respond_to_request`
/// و`cancel_request`، فلا يغيّر الطالب الحالة مباشرة.
class SupabaseExchangeRequestsRepository implements ExchangeRequestsRepository {
  SupabaseExchangeRequestsRepository(
    this._client,
    this._matching,
    this._catalog,
  );

  final SupabaseClient _client;
  final SubjectCatalog _catalog;

  /// الملف العام للزميل يأتي من التطابق (بقواعد الظهور نفسها).
  final MatchingRepository _matching;

  String get _userId => _client.auth.currentUser!.id;

  @override
  Future<ExchangeRequestOptionsModel> fetchOptions(String peerId) async {
    await _catalog.load();
    final (peer, rows, availability) = await (
      _matching.fetchStudentProfile(peerId),
      _client
          .from('skills')
          .select('id, subject_id, custom_title, lessons')
          .eq('owner_id', _userId)
          .eq('kind', 'teach')
          .order('created_at', ascending: true),
      // الأوقات لا تُقرأ من الجدول مباشرة: سياساته لصاحبها فقط.
      _client.rpc<Map<String, dynamic>>(
        'peer_availability',
        params: {'p_student': peerId},
      ),
    ).wait;
    return ExchangeRequestOptionsModel(
      peer: peer,
      // وصف المهارة: دروسها إن كُتبت، وإلا تصنيفها (كالوهمي).
      teachOptions: [
        for (final row in rows)
          if (_catalog.subjectOf(row) case final subject)
            ProfileSkillModel(
              title: subject.title,
              description:
                  row['lessons'] as String? ?? subject.categoryTitle ?? '',
              iconKey: subject.iconKey,
            ),
      ],
      learnOptions: peer.teaches,
      peerAvailability: WeeklyAvailabilityModel.fromMap(availability),
    );
  }

  @override
  Future<void> sendRequest(ExchangeRequestModel request) async {
    final message = request.message?.trim();
    // اسم المادة بالعربي دائماً، فيراه الزميل بالاسم نفسه أياً كانت لغته.
    await _catalog.load();
    await _conflicts(
      () => _client.from('exchange_requests').insert({
        'sender_id': _userId,
        'receiver_id': request.peerId,
        'teach_skill': _catalog.storedTitle(request.teachSkill),
        'learn_skill': _catalog.storedTitle(request.learnSkill),
        'starts_at': request.startsAt.toUtc().toIso8601String(),
        'goals': [for (final g in request.goals) g.trim()],
        'message': (message?.isEmpty ?? true) ? null : message,
      }),
    );
  }

  /// أخطاء الخادم المعروفة من validate_new_request وrespond_to_request
  /// تصل نصاً في رسالة الخطأ، فتتحول لسببها حتى تعرض الواجهة رسالته.
  static Future<T> _conflicts<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on PostgrestException catch (e) {
      for (final (code, conflict) in [
        ('duplicate_request', ExchangeConflict.duplicateRequest),
        ('schedule_conflict', ExchangeConflict.scheduleConflict),
        ('too_many_pending', ExchangeConflict.tooManyPending),
      ]) {
        if (e.message.contains(code)) throw ExchangeConflictException(conflict);
      }
      rethrow;
    }
  }

  @override
  Future<List<ExchangeRequestItemModel>> fetchIncoming() => _fetch('incoming');

  @override
  Future<List<ExchangeRequestItemModel>> fetchSent() => _fetch('sent');

  Future<List<ExchangeRequestItemModel>> _fetch(String direction) async {
    final rows = await _client.rpc<List<dynamic>>(
      'my_exchange_requests',
      params: {'p_direction': direction},
    );
    return [
      for (final row in rows)
        ExchangeRequestItemModel.fromMap(row as Map<String, dynamic>),
    ];
  }

  @override
  Future<void> acceptRequest(String requestId) => _conflicts(
    () => _client.rpc<void>(
      'respond_to_request',
      params: {'p_request': requestId, 'p_accept': true},
    ),
  );

  @override
  Future<void> rejectRequest(String requestId, RejectionReasonModel reason) =>
      _client.rpc<void>(
        'respond_to_request',
        params: {
          'p_request': requestId,
          'p_accept': false,
          'p_reason': reason.reason.name,
          'p_note': ?reason.note,
        },
      );

  @override
  Future<void> cancelRequest(String requestId) =>
      _client.rpc<void>('cancel_request', params: {'p_request': requestId});
}
