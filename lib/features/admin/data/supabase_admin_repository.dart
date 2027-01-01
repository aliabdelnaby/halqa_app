import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../auth/model/student_profile_model.dart';
import '../../sessions/data/supabase_session_room_repository.dart';
import '../../sessions/model/chat_message_model.dart';
import '../model/admin_alert_model.dart';
import '../model/admin_announcement_model.dart';
import '../model/admin_overview_model.dart';
import '../model/admin_report_chats_model.dart';
import '../model/admin_report_model.dart';
import '../model/admin_settings_model.dart';
import '../model/admin_skill_review_model.dart';
import '../model/admin_student_details_model.dart';
import '../model/admin_student_model.dart';
import '../model/admin_subject_model.dart';
import '../model/admin_support_request_model.dart';
import 'admin_repository.dart';

/// واجهة المدير من Supabase بدوال `admin_*` التي تتحقق من `is_staff()` على
/// الخادم. المواد ومدد الاحتفاظ تُقرأ من جدوليهما (سياستاهما تسمحان للمدير).
class SupabaseAdminRepository implements AdminRepository {
  SupabaseAdminRepository(this._client);

  final SupabaseClient _client;
  final _changes = StreamController<void>.broadcast();

  @override
  Stream<void> get changes => _changes.stream;

  Future<List<Map<String, dynamic>>> _rows(String function) async {
    final rows = await _client.rpc<List<dynamic>>(function);
    return rows.cast<Map<String, dynamic>>();
  }

  @override
  Future<AdminOverviewModel> fetchOverview() async {
    final map = await _client.rpc<Map<String, dynamic>?>('admin_overview');
    // null لغير المدير؛ لا يصل له التطبيق لكن نحمي القراءة.
    if (map == null) throw StateError('not_allowed');
    return AdminOverviewModel.fromMap(map);
  }

  @override
  Future<List<AdminAlertModel>> fetchAlerts() async => [
    for (final row in await _rows('admin_alerts')) AdminAlertModel.fromMap(row),
  ];

  @override
  Future<void> markAlertRead(String alertId) async {
    await _client.rpc<void>('admin_read_alert', params: {'p_alert': alertId});
    _changes.add(null);
  }

  @override
  Future<void> markAllAlertsRead() async {
    await _client.rpc<void>('admin_read_all_alerts');
    _changes.add(null);
  }

  @override
  Future<List<AdminReportModel>> fetchReports() async => [
    for (final row in await _rows('admin_reports'))
      AdminReportModel.fromMap(row),
  ];

  @override
  Future<void> closeReport(String reportId) async {
    await _client.rpc<void>(
      'admin_close_report',
      params: {'p_report': reportId},
    );
    _changes.add(null);
  }

  @override
  Future<AdminReportChatsModel> fetchReportChats(String reportId) async {
    final map = await _client.rpc<Map<String, dynamic>?>(
      'admin_report_chats',
      params: {'p_report': reportId},
    );
    if (map == null) throw StateError('not_found');
    return AdminReportChatsModel.fromMap(map);
  }

  @override
  Future<List<ChatMessageModel>> fetchReportMessages(
    String reportId,
    String sessionId,
  ) async {
    final rows = await _client.rpc<List<dynamic>>(
      'admin_report_messages',
      params: {'p_report': reportId, 'p_session': sessionId},
    );
    return Future.wait([
      for (final row in rows.cast<Map<String, dynamic>>()) _message(row),
    ]);
  }

  Future<ChatMessageModel> _message(Map<String, dynamic> row) async {
    final storagePath = row['attachment_path'] as String?;
    return ChatMessageModel(
      id: row['id'] as String,
      sender: row['from_reporter'] == true ? ChatSender.me : ChatSender.peer,
      kind: ChatMessageKind.values.byName(row['kind'] as String),
      sentAt: DateTime.parse(row['created_at'] as String).toLocal(),
      text: row['body'] as String? ?? '',
      attachment: storagePath == null
          ? null
          : ChatAttachmentModel(
              name: row['attachment_name'] as String? ?? '',
              sizeBytes: row['attachment_size'] as int? ?? 0,
              // المحذوف بعد مدة الاحتفاظ لا يُطلب من الخادم.
              path: row['attachment_deleted_at'] == null
                  ? await SupabaseSessionRoomRepository.localCopy(
                      _client,
                      storagePath,
                    )
                  : '',
              duration: switch (row['duration_ms']) {
                final int ms => Duration(milliseconds: ms),
                _ => null,
              },
            ),
    );
  }

  @override
  Future<void> setSuspended(String studentId, {required bool suspended}) =>
      _client.rpc<void>(
        'admin_set_suspended',
        params: {'p_student': studentId, 'p_suspended': suspended},
      );

  @override
  Future<List<AdminSupportRequestModel>> fetchSupportRequests() async => [
    for (final row in await _rows('admin_support_requests'))
      AdminSupportRequestModel.fromMap(row),
  ];

  @override
  Future<void> resolveSupport(String requestId, {String? reply}) async {
    await _client.rpc<void>(
      'admin_resolve_support',
      params: {'p_request': requestId, 'p_reply': reply},
    );
    _changes.add(null);
  }

  @override
  Future<List<AdminStudentModel>> fetchStudents() async => [
    for (final row in await _rows('admin_students'))
      AdminStudentModel.fromMap(row),
  ];

  @override
  Future<AdminStudentDetailsModel> fetchStudent(String studentId) async {
    final map = await _client.rpc<Map<String, dynamic>?>(
      'admin_student',
      params: {'p_student': studentId},
    );
    if (map == null) throw StateError('not_found');
    return AdminStudentDetailsModel.fromMap(map);
  }

  @override
  Future<List<AdminSkillReviewModel>> fetchSkillReviews() async => [
    for (final row in await _rows('admin_pending_skills'))
      AdminSkillReviewModel.fromMap(row),
  ];

  @override
  Future<void> approveSkill(String skillId) async {
    await _client.rpc<void>(
      'admin_approve_skill',
      params: {'p_skill': skillId},
    );
    _changes.add(null);
  }

  @override
  Future<void> deleteSkill(String skillId) async {
    await _client.rpc<void>('admin_delete_skill', params: {'p_skill': skillId});
    _changes.add(null);
  }

  @override
  Future<void> clearBio(String studentId) =>
      _client.rpc<void>('admin_clear_bio', params: {'p_student': studentId});

  @override
  Future<void> setGrade(
    String studentId, {
    required EducationStage stage,
    required int grade,
  }) => _client.rpc<void>(
    'admin_set_grade',
    params: {'p_student': studentId, 'p_stage': stage.name, 'p_grade': grade},
  );

  @override
  Future<AdminSettingsModel> fetchSettings() async {
    final user = _client.auth.currentUser;
    final results = await Future.wait([
      _client.from('subjects').select().order('sort_order'),
      _client.from('app_settings').select('key, value'),
      _client
          .from('profiles')
          .select('display_name, username')
          .eq('id', user?.id ?? '')
          .maybeSingle(),
    ]);
    final subjects = results[0]! as List<dynamic>;
    final settings = {
      for (final row in (results[1]! as List<dynamic>).cast<Map>())
        row['key']: row['value'],
    };
    final profile = results[2] as Map<String, dynamic>?;
    return AdminSettingsModel(
      subjects: [
        for (final row in subjects.cast<Map<String, dynamic>>())
          AdminSubjectModel.fromMap(row),
      ],
      retention: {
        for (final r in AdminRetention.values)
          if (settings[r.key] case final num days) r: days.toInt(),
      },
      adminName:
          profile?['display_name'] as String? ??
          profile?['username'] as String? ??
          '',
      adminEmail: user?.email,
    );
  }

  @override
  Future<void> saveSubject(AdminSubjectDraft draft) => _client.rpc<void>(
    'admin_save_subject',
    params: {
      'p_id': draft.id,
      'p_title': draft.title,
      'p_title_en': draft.titleEn,
      'p_group': draft.group.name,
    },
  );

  @override
  Future<void> setSubjectActive(String subjectId, {required bool active}) =>
      _client.rpc<void>(
        'admin_set_subject_active',
        params: {'p_id': subjectId, 'p_active': active},
      );

  @override
  Future<void> deleteSubject(String subjectId) async {
    try {
      await _client.rpc<void>(
        'admin_delete_subject',
        params: {'p_id': subjectId},
      );
    } on PostgrestException catch (e) {
      if (e.message.contains('subject_in_use')) {
        throw const SubjectInUseException();
      }
      rethrow;
    }
  }

  @override
  Future<void> setRetention(AdminRetention retention, int days) =>
      _client.rpc<void>(
        'admin_set_retention',
        params: {'p_key': retention.key, 'p_days': days},
      );

  @override
  Future<int> countAudience(AdminAudience audience) async {
    final count = await _client.rpc<int>(
      'admin_announcement_audience',
      params: audience.toParams(),
    );
    return count;
  }

  @override
  Future<int> sendAnnouncement(AdminAnnouncementDraft draft) async {
    final count = await _client.rpc<int>(
      'admin_send_announcement',
      params: {
        'p_title': draft.title.trim(),
        'p_body': draft.body.trim(),
        ...draft.audience.toParams(),
      },
    );
    return count;
  }

  @override
  Future<List<AdminAnnouncementRecord>> fetchAnnouncementLog() async => [
    for (final row in await _rows('admin_announcement_log'))
      AdminAnnouncementRecord.fromMap(row),
  ];
}
