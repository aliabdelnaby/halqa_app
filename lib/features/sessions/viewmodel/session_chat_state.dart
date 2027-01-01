import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';

/// تنبيه يظهر برسالة سفلية بعد محاولة فاشلة.
enum ChatNotice {
  fileTooLarge,
  micDenied,
  sendFailed,
  fileUnavailable,
  noAppToOpen,
  noShowReported,
  noShowFailed,
  contactBlocked,
  earlyLimit,
  earlyTextOnly,
}

/// حالة شات الجلسة: الجلسة ورسائلها، والتسجيل الجاري، وآخر تنبيه.
class SessionChatState extends Equatable {
  const SessionChatState({
    this.status = LoadStatus.loading,
    this.session,
    this.messages = const [],
    this.hasOlder = false,
    this.loadingOlder = false,
    this.olderFailed = false,
    this.isSending = false,
    this.recordingSince,
    this.notice,
    this.noticeCount = 0,
  });

  final LoadStatus status;
  final SessionModel? session;

  /// الأقدم أولاً.
  final List<ChatMessageModel> messages;

  /// في الخادم رسائل أقدم لم تُحمَّل بعد (الشات يفتح على آخرها).
  final bool hasOlder;
  final bool loadingOlder;

  /// فشلت الصفحة الأقدم: يظهر «إعادة المحاولة» بدل التحميل التلقائي.
  final bool olderFailed;
  final bool isSending;

  /// بداية التسجيل الجاري، أو null بلا تسجيل.
  final DateTime? recordingSince;
  final ChatNotice? notice;

  /// يزيد مع كل تنبيه حتى يظهر التنبيه نفسه مرة أخرى.
  final int noticeCount;

  bool get isRecording => recordingSince != null;

  /// «زميلي لم يحضر» بعد المهلة ما دام الزميل لم يكتب منذ البداية.
  bool canReportNoShowAt(DateTime now) {
    final s = session;
    if (s == null || !s.noShowAllowedAt(now)) return false;
    return !messages.any(
      (m) => m.sender == ChatSender.peer && !m.sentAt.isBefore(s.startsAt),
    );
  }

  /// قبل فتح الكتابة: عدد ما بقي للطالب من رسائله النصية، وإلا null.
  int? earlyMessagesLeftAt(DateTime now) {
    final s = session;
    if (s == null || !s.isEarlyAt(now)) return null;
    final sent = messages
        .where(
          (m) =>
              m.isMine &&
              m.kind != ChatMessageKind.screenshot &&
              m.sentAt.isBefore(s.writingOpensAt),
        )
        .length;
    return (SessionModel.earlyMessagesLimit - sent).clamp(
      0,
      SessionModel.earlyMessagesLimit,
    );
  }

  SessionChatState copyWith({
    LoadStatus? status,
    SessionModel? session,
    List<ChatMessageModel>? messages,
    bool? hasOlder,
    bool? loadingOlder,
    bool? olderFailed,
    bool? isSending,
    DateTime? Function()? recordingSince,
  }) => SessionChatState(
    status: status ?? this.status,
    session: session ?? this.session,
    messages: messages ?? this.messages,
    hasOlder: hasOlder ?? this.hasOlder,
    loadingOlder: loadingOlder ?? this.loadingOlder,
    olderFailed: olderFailed ?? this.olderFailed,
    isSending: isSending ?? this.isSending,
    recordingSince: recordingSince == null
        ? this.recordingSince
        : recordingSince(),
    notice: notice,
    noticeCount: noticeCount,
  );

  SessionChatState withNotice(ChatNotice value) => SessionChatState(
    status: status,
    session: session,
    messages: messages,
    hasOlder: hasOlder,
    loadingOlder: loadingOlder,
    olderFailed: olderFailed,
    isSending: false,
    notice: value,
    noticeCount: noticeCount + 1,
  );

  @override
  List<Object?> get props => [
    status,
    session,
    messages,
    hasOlder,
    loadingOlder,
    olderFailed,
    isSending,
    recordingSince,
    notice,
    noticeCount,
  ];
}
