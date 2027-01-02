import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../../sessions/model/chat_message_model.dart';
import '../model/admin_report_chats_model.dart';

/// تعذّر فتح مرفق: محذوف أو بلا تطبيق قارئ على الجهاز.
enum AdminChatNotice { fileUnavailable, noAppToOpen }

/// حالة «محادثة البلاغ»: الجلسات ([status])، وصفحاتها الأولى
/// ([messagesStatus]) وما حُمِّل من رسائل المختارة منها ([page]).
/// [noticeCount] يتغير مع كل تنبيه فيظهر ولو تكرر.
class AdminReportChatState extends Equatable {
  const AdminReportChatState({
    this.status = LoadStatus.loading,
    this.chats,
    this.selectedId,
    this.messagesStatus = LoadStatus.loading,
    this.page = const PagedItems(),
    this.notice,
    this.noticeCount = 0,
  });

  final LoadStatus status;
  final AdminReportChatsModel? chats;
  final String? selectedId;
  final LoadStatus messagesStatus;
  final PagedItems<ChatMessageModel> page;
  final AdminChatNotice? notice;
  final int noticeCount;

  List<ChatMessageModel> get messages => page.items;

  AdminReportChatState copyWith({
    LoadStatus? status,
    AdminReportChatsModel? chats,
    String? selectedId,
    LoadStatus? messagesStatus,
    PagedItems<ChatMessageModel>? page,
  }) => AdminReportChatState(
    status: status ?? this.status,
    chats: chats ?? this.chats,
    selectedId: selectedId ?? this.selectedId,
    messagesStatus: messagesStatus ?? this.messagesStatus,
    page: page ?? this.page,
    notice: notice,
    noticeCount: noticeCount,
  );

  AdminReportChatState withNotice(AdminChatNotice value) =>
      AdminReportChatState(
        status: status,
        chats: chats,
        selectedId: selectedId,
        messagesStatus: messagesStatus,
        page: page,
        notice: value,
        noticeCount: noticeCount + 1,
      );

  @override
  List<Object?> get props => [
    status,
    chats,
    selectedId,
    messagesStatus,
    page,
    notice,
    noticeCount,
  ];
}
