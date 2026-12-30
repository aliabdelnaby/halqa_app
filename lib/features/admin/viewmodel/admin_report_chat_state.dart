import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../sessions/model/chat_message_model.dart';
import '../model/admin_report_chats_model.dart';

/// تعذّر فتح مرفق: محذوف أو بلا تطبيق قارئ على الجهاز.
enum AdminChatNotice { fileUnavailable, noAppToOpen }

/// حالة «محادثة البلاغ»: الجلسات ([status])، ورسائل المختارة منها
/// ([messagesStatus]). [noticeCount] يتغير مع كل تنبيه فيظهر ولو تكرر.
class AdminReportChatState extends Equatable {
  const AdminReportChatState({
    this.status = LoadStatus.loading,
    this.chats,
    this.selectedId,
    this.messagesStatus = LoadStatus.loading,
    this.messages = const [],
    this.notice,
    this.noticeCount = 0,
  });

  final LoadStatus status;
  final AdminReportChatsModel? chats;
  final String? selectedId;
  final LoadStatus messagesStatus;
  final List<ChatMessageModel> messages;
  final AdminChatNotice? notice;
  final int noticeCount;

  AdminReportChatState copyWith({
    LoadStatus? status,
    AdminReportChatsModel? chats,
    String? selectedId,
    LoadStatus? messagesStatus,
    List<ChatMessageModel>? messages,
  }) => AdminReportChatState(
    status: status ?? this.status,
    chats: chats ?? this.chats,
    selectedId: selectedId ?? this.selectedId,
    messagesStatus: messagesStatus ?? this.messagesStatus,
    messages: messages ?? this.messages,
    notice: notice,
    noticeCount: noticeCount,
  );

  AdminReportChatState withNotice(AdminChatNotice value) =>
      AdminReportChatState(
        status: status,
        chats: chats,
        selectedId: selectedId,
        messagesStatus: messagesStatus,
        messages: messages,
        notice: value,
        noticeCount: noticeCount + 1,
      );

  @override
  List<Object?> get props => [
    status,
    chats,
    selectedId,
    messagesStatus,
    messages,
    notice,
    noticeCount,
  ];
}
