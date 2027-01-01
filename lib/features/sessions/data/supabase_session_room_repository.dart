import 'dart:async';
import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/utils/paged_items.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import '../model/session_rating_model.dart';
import 'session_room_repository.dart';
import 'sessions_repository.dart';

/// شات الجلسة وتقييمها من Supabase: الرسائل في `session_messages` (والإرسال
/// يتحقق منه RLS: عضو، والجلسة غير ملغاة، وقبل 24 ساعة من نهايتها)، والمرفقات
/// في حاوية `session-attachments` بمسار `<session_id>/<اسم>`، ورسائل الزميل
/// لحظياً عبر Realtime، والتقييم بدالة `submit_rating`.
///
/// الواجهة تعرض المرفقات من ملف على الجهاز، فيُنزَّل كل مرفق مرة واحدة إلى
/// مجلد مؤقت ويُعاد مساره.
class SupabaseSessionRoomRepository implements SessionRoomRepository {
  SupabaseSessionRoomRepository(this._client, this._sessions, {this.onRated});

  final SupabaseClient _client;

  /// الجلسة نفسها من «جلساتي» (الزميل والحالة من وجهة نظر الطالب).
  final SessionsRepository _sessions;

  /// يُستدعى بعد التقييم أو «لم يحضر» ليعيد «جلساتي» والشات والحساب التحميل.
  final void Function()? onRated;

  static const _bucket = 'session-attachments';

  String get _userId => _client.auth.currentUser!.id;

  @override
  Future<SessionModel> fetchSession(String sessionId) async {
    final sessions = await _sessions.fetchSessions();
    return sessions.firstWhere(
      (s) => s.id == sessionId,
      orElse: () => throw StateError('Session $sessionId not found'),
    );
  }

  @override
  Future<PageResult<ChatMessageModel>> fetchMessages(
    String sessionId, {
    DateTime? before,
    int limit = ChatMessageModel.pageSize,
  }) async {
    var query = _client
        .from('session_messages')
        .select()
        .eq('session_id', sessionId);
    // بالوقت لا بالترتيب: رسائل جديدة تصل لحظياً فتُزيح أي ترقيم.
    if (before != null) {
      query = query.lt('created_at', before.toUtc().toIso8601String());
    }
    // الأحدث أولاً بعنصر زائد، ثم تُقلب لأن الشات يعرض الأقدم أولاً. وكل مرفق
    // يُنزَّل للجهاز، فالصفحة تمنع تنزيل مرفقات الشات كله عند فتحه.
    final rows = await query
        .order('created_at', ascending: false)
        .limit(limit + 1);
    final messages = await Future.wait([
      for (final row in rows.take(limit)) _message(row),
    ]);
    return PageResult(messages.reversed.toList(), hasMore: rows.length > limit);
  }

  @override
  Stream<ChatMessageModel> watchMessages(String sessionId) {
    late final RealtimeChannel channel;
    late final StreamController<ChatMessageModel> controller;
    controller = StreamController<ChatMessageModel>(
      onListen: () {
        channel = _client
            .channel('session-messages-$sessionId')
            .onPostgresChanges(
              event: PostgresChangeEvent.insert,
              schema: 'public',
              table: 'session_messages',
              filter: PostgresChangeFilter(
                type: PostgresChangeFilterType.eq,
                column: 'session_id',
                value: sessionId,
              ),
              callback: (payload) async {
                final row = payload.newRecord;
                // رسائلي تُضاف عند إرسالها، فنكتفي برسائل الزميل.
                if (row['sender_id'] == _userId) return;
                final message = await _message(row);
                if (!controller.isClosed) controller.add(message);
              },
            )
            .subscribe();
      },
      onCancel: () => _client.removeChannel(channel),
    );
    return controller.stream;
  }

  @override
  Future<ChatMessageModel> sendMessage(
    String sessionId, {
    required ChatMessageKind kind,
    String text = '',
    ChatAttachmentModel? attachment,
  }) async {
    String? storagePath;
    if (attachment != null) {
      // اسم آمن في التخزين (الأسماء العربية قد تُرفض)، والاسم الأصلي في الجدول.
      final ext = attachment.name.contains('.')
          ? '.${attachment.name.split('.').last.toLowerCase()}'
          : '';
      storagePath =
          '$sessionId/${_userId}_${DateTime.now().microsecondsSinceEpoch}$ext';
      await _client.storage
          .from(_bucket)
          .upload(storagePath, File(attachment.path));
    }
    final Map<String, dynamic> row;
    try {
      row = await _client
          .from('session_messages')
          .insert({
            'session_id': sessionId,
            'sender_id': _userId,
            'kind': kind.name,
            'body': kind == ChatMessageKind.text ? text : null,
            'attachment_path': storagePath,
            'attachment_name': attachment?.name,
            'attachment_size': attachment?.sizeBytes,
            'duration_ms': attachment?.duration?.inMilliseconds,
          })
          .select()
          .single();
    } on PostgrestException catch (e) {
      // مشغّل block_contact_info يرفض الأرقام والروابط.
      if (e.message.contains('contact_not_allowed')) {
        throw const ContactNotAllowedException();
      }
      // مشغّل limit_early_messages قبل فتح الكتابة.
      if (e.message.contains('early_text_only')) {
        throw const EarlyChatLimitException(textOnly: true);
      }
      if (e.message.contains('early_limit_reached')) {
        throw const EarlyChatLimitException();
      }
      rethrow;
    }
    return ChatMessageModel(
      id: row['id'] as String,
      sender: ChatSender.me,
      kind: kind,
      sentAt: DateTime.parse(row['created_at'] as String).toLocal(),
      text: text,
      // الملف ما زال على الجهاز، فلا داعي لتنزيله.
      attachment: attachment,
    );
  }

  @override
  Future<void> rateSession(String sessionId, SessionRatingModel rating) async {
    final note = rating.note.trim();
    await _client.rpc<void>(
      'submit_rating',
      params: {
        'p_session': sessionId,
        'p_stars': rating.stars,
        'p_tags': [for (final t in rating.tags) t.name],
        'p_note': note.isEmpty ? null : note,
      },
    );
    onRated?.call();
  }

  @override
  Future<void> reportNoShow(String sessionId) async {
    await _client.rpc<void>('report_no_show', params: {'p_session': sessionId});
    onRated?.call();
  }

  @override
  Future<void> logContactAttempt() async {
    try {
      await _client.rpc<void>('log_contact_attempt');
    } catch (_) {
      // تنبيه المدير ليس شرطاً لشيء عند الطالب.
    }
  }

  Future<ChatMessageModel> _message(Map<String, dynamic> row) async {
    final storagePath = row['attachment_path'] as String?;
    return ChatMessageModel(
      id: row['id'] as String,
      sender: row['sender_id'] == _userId ? ChatSender.me : ChatSender.peer,
      kind: ChatMessageKind.values.byName(row['kind'] as String),
      sentAt: DateTime.parse(row['created_at'] as String).toLocal(),
      text: row['body'] as String? ?? '',
      attachment: storagePath == null
          ? null
          : ChatAttachmentModel(
              name: row['attachment_name'] as String? ?? '',
              sizeBytes: row['attachment_size'] as int? ?? 0,
              // الملف المحذوف بعد مدة الاحتفاظ لا يُطلب من الخادم.
              path: row['attachment_deleted_at'] == null
                  ? await localCopy(_client, storagePath)
                  : '',
              duration: switch (row['duration_ms']) {
                final int ms => Duration(milliseconds: ms),
                _ => null,
              },
            ),
    );
  }

  /// ينزّل المرفق مرة واحدة إلى مجلد مؤقت. عند الفشل (حُذف بعد مدة الاحتفاظ
  /// أو انقطع الاتصال) يرجع مساراً فارغاً فتظهر «تعذّر فتح الملف». عامة لأن
  /// شات البلاغ عند المدير يعرض المرفقات نفسها.
  static Future<String> localCopy(
    SupabaseClient client,
    String storagePath,
  ) async {
    final file = File(
      '${Directory.systemTemp.path}/halqa_chat/${storagePath.replaceAll('/', '_')}',
    );
    if (await file.exists()) return file.path;
    try {
      final bytes = await client.storage.from(_bucket).download(storagePath);
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes);
      return file.path;
    } catch (_) {
      return '';
    }
  }
}
