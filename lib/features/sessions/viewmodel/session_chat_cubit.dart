import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/chat_media.dart';
import '../data/session_room_repository.dart';
import '../model/chat_contact_filter.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import 'session_chat_state.dart';

/// شات الجلسة: التحميل، وإرسال النص والمرفقات والصوت. التسجيل يقف ويُرسل
/// وحده عند دقيقتين. ولقطة الشاشة تُرسل تنبيهاً يظهر للطرفين.
class SessionChatCubit extends Cubit<SessionChatState> {
  SessionChatCubit(
    this.sessionId,
    this._repository,
    this._media, {
    required Stream<void> sessionChanges,
  }) : super(const SessionChatState()) {
    // التقييم من صفحته يغيّر مرحلة الجلسة (يختفي «إنهاء الجلسة»).
    _changes = sessionChanges.listen((_) => _refreshSession());
    _captures = _media.screenCaptures.listen((_) => _reportScreenshot());
  }

  final String sessionId;
  final SessionRoomRepository _repository;
  final ChatMedia _media;
  late final StreamSubscription<void> _changes;
  late final StreamSubscription<void> _captures;
  DateTime? _lastScreenshot;
  StreamSubscription<ChatMessageModel>? _incoming;
  VoiceRecorder? _recorder;

  static const _screenshotGap = Duration(seconds: 3);
  Timer? _recordLimit;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (session, page) = await (
        _repository.fetchSession(sessionId),
        _repository.fetchMessages(sessionId),
      ).wait;
      if (isClosed) return;
      emit(
        state.copyWith(
          status: LoadStatus.success,
          session: session,
          messages: page.items,
          hasOlder: page.hasMore,
        ),
      );
      // رسائل الزميل تصل لحظياً بعد التحميل الأول.
      _incoming ??= _repository.watchMessages(sessionId).listen(_receive);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  /// الصفحة الأقدم عند التمرير لأعلى، قبل أقدم رسالة ظاهرة.
  Future<void> loadOlder() async {
    if (!state.hasOlder || state.loadingOlder || state.messages.isEmpty) {
      return;
    }
    emit(state.copyWith(loadingOlder: true, olderFailed: false));
    try {
      final page = await _repository.fetchMessages(
        sessionId,
        before: state.messages.first.sentAt,
      );
      if (isClosed) return;
      final known = {for (final m in state.messages) m.id};
      emit(
        state.copyWith(
          messages: [
            for (final m in page.items)
              if (!known.contains(m.id)) m,
            ...state.messages,
          ],
          hasOlder: page.hasMore,
          loadingOlder: false,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(state.copyWith(loadingOlder: false, olderFailed: true));
      }
    }
  }

  /// يمنع النص الذي فيه رقم أو رابط أو بريد قبل إرساله برسالة تنبيه، فيبقى
  /// النص في الحقل ليعدّله الطالب.
  bool acceptsText(String text) {
    if (!ChatContactFilter.hasContactInfo(text)) return true;
    emit(state.withNotice(ChatNotice.contactBlocked));
    // المحاولة المتكررة تصل للمدير تنبيهاً على الخادم.
    unawaited(_repository.logContactAttempt());
    return false;
  }

  Future<void> sendText(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty || !acceptsText(trimmed)) return Future.value();
    if (state.earlyMessagesLeftAt(DateTime.now()) == 0) {
      emit(state.withNotice(ChatNotice.earlyLimit));
      return Future.value();
    }
    return _send(ChatMessageKind.text, text: trimmed);
  }

  /// قبل فتح الكتابة: نص فقط، فلا مرفقات ولا صوت.
  bool _blockedEarly() {
    if (state.earlyMessagesLeftAt(DateTime.now()) == null) return false;
    emit(state.withNotice(ChatNotice.earlyTextOnly));
    return true;
  }

  Future<void> sendAttachment(AttachmentSource source) async {
    if (_blockedEarly()) return;
    final attachment = await _media.pick(source);
    if (attachment == null || isClosed) return;
    if (attachment.isTooLarge) {
      emit(state.withNotice(ChatNotice.fileTooLarge));
      return;
    }
    final kind = source == AttachmentSource.document
        ? ChatMessageKind.file
        : ChatMessageKind.image;
    await _send(kind, attachment: attachment);
  }

  /// يفتح الملف في تطبيق قارئ على الجهاز. الملفات التجريبية بلا مسار
  /// (لا تخزين بعد) فتظهر رسالة بدل الفتح.
  Future<void> openFile(ChatAttachmentModel attachment) async {
    if (attachment.path.isEmpty) {
      emit(state.withNotice(ChatNotice.fileUnavailable));
      return;
    }
    try {
      final result = await _media.open(attachment.path);
      if (isClosed) return;
      switch (result) {
        case FileOpenResult.opened:
          break;
        case FileOpenResult.noApp:
          emit(state.withNotice(ChatNotice.noAppToOpen));
        case FileOpenResult.failed:
          emit(state.withNotice(ChatNotice.fileUnavailable));
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ChatNotice.fileUnavailable));
    }
  }

  /// «زميلي لم يحضر»: تُلغى الجلسة فيصير الشات للقراءة فقط.
  Future<void> reportNoShow() async {
    try {
      await _repository.reportNoShow(sessionId);
      if (isClosed) return;
      emit(state.withNotice(ChatNotice.noShowReported));
      await _refreshSession();
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ChatNotice.noShowFailed));
    }
  }

  Future<void> startRecording() async {
    if (state.isRecording || _blockedEarly()) return;
    final recorder = _recorder ??= _media.createRecorder();
    try {
      if (!await recorder.start()) {
        if (!isClosed) emit(state.withNotice(ChatNotice.micDenied));
        return;
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ChatNotice.sendFailed));
      return;
    }
    if (isClosed) return;
    emit(state.copyWith(recordingSince: DateTime.now));
    _recordLimit = Timer(ChatAttachmentModel.maxVoice, finishRecording);
  }

  Future<void> cancelRecording() async {
    _recordLimit?.cancel();
    if (!state.isRecording) return;
    emit(state.copyWith(recordingSince: () => null));
    await _recorder?.cancel();
  }

  Future<void> finishRecording() async {
    _recordLimit?.cancel();
    final since = state.recordingSince;
    if (since == null) return;
    emit(state.copyWith(recordingSince: () => null));
    final elapsed = DateTime.now().difference(since);
    final duration = elapsed > ChatAttachmentModel.maxVoice
        ? ChatAttachmentModel.maxVoice
        : elapsed;
    try {
      final voice = await _recorder?.stop(duration);
      if (voice != null) await _send(ChatMessageKind.voice, attachment: voice);
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ChatNotice.sendFailed));
    }
  }

  Future<void> _send(
    ChatMessageKind kind, {
    String text = '',
    ChatAttachmentModel? attachment,
  }) async {
    emit(state.copyWith(isSending: true));
    try {
      final message = await _repository.sendMessage(
        sessionId,
        kind: kind,
        text: text,
        attachment: attachment,
      );
      if (isClosed) return;
      emit(
        state.copyWith(
          isSending: false,
          messages: state.messages.any((m) => m.id == message.id)
              ? state.messages
              : [...state.messages, message],
        ),
      );
    } on ContactNotAllowedException {
      if (!isClosed) emit(state.withNotice(ChatNotice.contactBlocked));
    } on EarlyChatLimitException catch (e) {
      if (!isClosed) {
        emit(
          state.withNotice(
            e.textOnly ? ChatNotice.earlyTextOnly : ChatNotice.earlyLimit,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(ChatNotice.sendFailed));
    }
  }

  /// لقطة شاشة: سطر «أخذ لقطة شاشة» للطرفين ما دام الشات مفتوحاً للكتابة.
  /// اللقطات المتتالية خلال ثوانٍ تُحسب مرة، والفشل بلا رسالة لأن الطالب
  /// لم يطلب شيئاً.
  Future<void> _reportScreenshot() async {
    final session = state.session;
    final now = DateTime.now();
    if (session == null || session.phaseAt(now) == SessionRoomPhase.closed) {
      return;
    }
    final last = _lastScreenshot;
    if (last != null && now.difference(last) < _screenshotGap) return;
    _lastScreenshot = now;
    try {
      final message = await _repository.sendMessage(
        sessionId,
        kind: ChatMessageKind.screenshot,
      );
      _receive(message);
    } catch (_) {
      // تبقى المحادثة كما هي.
    }
  }

  /// رسالة وصلت لحظياً؛ رسالتي التي أُضيفت عند الإرسال لا تتكرر.
  void _receive(ChatMessageModel message) {
    if (isClosed || state.messages.any((m) => m.id == message.id)) return;
    emit(state.copyWith(messages: [...state.messages, message]));
  }

  Future<void> _refreshSession() async {
    try {
      final session = await _repository.fetchSession(sessionId);
      if (!isClosed) emit(state.copyWith(session: session));
    } catch (_) {
      // تبقى الحالة السابقة حتى إعادة الفتح.
    }
  }

  @override
  Future<void> close() async {
    _recordLimit?.cancel();
    await _changes.cancel();
    await _captures.cancel();
    await _incoming?.cancel();
    await _recorder?.dispose();
    return super.close();
  }
}
