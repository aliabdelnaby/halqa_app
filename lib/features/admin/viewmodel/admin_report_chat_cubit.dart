import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../sessions/data/chat_media.dart';
import '../../sessions/model/chat_message_model.dart';
import '../data/admin_repository.dart';
import 'admin_report_chat_state.dart';

/// «محادثة البلاغ» للقراءة فقط: جلسات طرفي البلاغ، والأحدث مختارة أولاً،
/// ورسائل الجلسة المختارة، وفتح مرفقاتها.
class AdminReportChatCubit extends Cubit<AdminReportChatState> {
  AdminReportChatCubit(this._repository, this._media, this.reportId)
    : super(const AdminReportChatState());

  final AdminRepository _repository;
  final ChatMedia _media;
  final String reportId;

  Future<void> load() async {
    emit(const AdminReportChatState());
    try {
      final chats = await _repository.fetchReportChats(reportId);
      if (isClosed) return;
      emit(state.copyWith(status: LoadStatus.success, chats: chats));
      if (chats.sessions.isNotEmpty) await select(chats.sessions.first.id);
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  /// الضغط على الجلسة المختارة يعيد تحميلها (إعادة المحاولة بعد الفشل).
  Future<void> select(String sessionId) async {
    emit(
      state.copyWith(
        selectedId: sessionId,
        messagesStatus: LoadStatus.loading,
        messages: const [],
      ),
    );
    try {
      final messages = await _repository.fetchReportMessages(
        reportId,
        sessionId,
      );
      // اختيار جلسة أخرى أثناء التحميل يتجاهل هذه النتيجة.
      if (isClosed || state.selectedId != sessionId) return;
      emit(
        state.copyWith(messagesStatus: LoadStatus.success, messages: messages),
      );
    } catch (_) {
      if (!isClosed && state.selectedId == sessionId) {
        emit(state.copyWith(messagesStatus: LoadStatus.failure));
      }
    }
  }

  Future<void> openFile(ChatAttachmentModel attachment) async {
    if (attachment.path.isEmpty) {
      emit(state.withNotice(AdminChatNotice.fileUnavailable));
      return;
    }
    try {
      final result = await _media.open(attachment.path);
      if (isClosed) return;
      switch (result) {
        case FileOpenResult.opened:
          break;
        case FileOpenResult.noApp:
          emit(state.withNotice(AdminChatNotice.noAppToOpen));
        case FileOpenResult.failed:
          emit(state.withNotice(AdminChatNotice.fileUnavailable));
      }
    } catch (_) {
      if (!isClosed) emit(state.withNotice(AdminChatNotice.fileUnavailable));
    }
  }
}
