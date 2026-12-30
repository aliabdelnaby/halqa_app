import '../../sessions/model/chat_message_model.dart';
import '../model/admin_report_chats_model.dart';

/// محادثات البلاغات الوهمية: البلاغ الأول بجلسة واحدة، والثاني بجلستين،
/// والباقي بلا محادثات. رسائل صاحب البلاغ «me». الأوقات تُحسب من [now].
abstract final class MockAdminChats {
  static AdminReportChatsModel chats(String reportId, DateTime now) =>
      switch (reportId) {
        'report-1' => AdminReportChatsModel(
          reporterId: 'student-1',
          reporterUsername: 'khaled_s',
          reportedId: 'student-9',
          reportedUsername: 'majed_99',
          sessions: [
            AdminChatSessionModel(
              id: 'chat-1',
              startsAt: now.subtract(const Duration(days: 1, hours: 3)),
              firstSkill: 'Python',
              secondSkill: 'الرياضيات',
            ),
          ],
        ),
        'report-2' => AdminReportChatsModel(
          reporterId: 'student-21',
          reporterUsername: 'saad_m',
          reportedId: 'student-12',
          reportedUsername: 'faisal_d',
          sessions: [
            AdminChatSessionModel(
              id: 'chat-2',
              startsAt: now.subtract(const Duration(days: 2)),
              firstSkill: 'الفيزياء',
              secondSkill: 'مهارات الإلقاء',
            ),
            AdminChatSessionModel(
              id: 'chat-3',
              startsAt: now.subtract(const Duration(days: 9)),
              firstSkill: 'الكيمياء',
              secondSkill: 'التصميم الجرافيكي',
              cancelled: true,
            ),
          ],
        ),
        _ => const AdminReportChatsModel(sessions: []),
      };

  static List<ChatMessageModel> messages(String sessionId, DateTime now) {
    DateTime at(int minutes) => now
        .subtract(const Duration(days: 1, hours: 3))
        .add(Duration(minutes: minutes));
    ChatMessageModel text(String id, ChatSender sender, int m, String t) =>
        ChatMessageModel(
          id: id,
          sender: sender,
          kind: ChatMessageKind.text,
          sentAt: at(m),
          text: t,
        );
    const me = ChatSender.me;
    const peer = ChatSender.peer;
    return switch (sessionId) {
      'chat-1' => [
        text('m1', me, 0, 'السلام عليكم، جاهز نبدأ بأساسيات Python؟'),
        text('m2', peer, 2, 'وعليكم السلام، جاهز'),
        ChatMessageModel(
          id: 'm3',
          sender: me,
          kind: ChatMessageKind.file,
          sentAt: at(5),
          attachment: const ChatAttachmentModel(
            name: 'ملخص الدرس.pdf',
            sizeBytes: 1200000,
          ),
        ),
        ChatMessageModel(
          id: 'm4',
          sender: peer,
          kind: ChatMessageKind.screenshot,
          sentAt: at(20),
        ),
        text('m5', peer, 70, 'كلمني برا التطبيق أسهل'),
        text('m6', me, 72, 'لا، نكمل هنا في الجلسة القادمة'),
      ],
      'chat-2' => [
        text('m7', me, 0, 'نبدأ بقوانين نيوتن؟'),
        text('m8', peer, 3, 'ادخل على هذا الموقع وبنشرح منه'),
      ],
      'chat-3' => [text('m9', peer, 0, 'متى نبدأ؟')],
      _ => const [],
    };
  }
}
