import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import 'mock_sessions.dart';

/// رسائل الشات الوهمية الأولى بنفس التصميم: للجلسة الجارية نص وصوت وصورة
/// وملف وتنبيه لقطة شاشة من الزميل، وللجلسات المكتملة رسالتا شكر. المرفقات
/// بلا ملفات (للعرض فقط).
List<ChatMessageModel> mockSessionMessages(SessionModel session) {
  final start = session.startsAt;
  ChatMessageModel msg(
    String id,
    ChatSender sender,
    int minutes, {
    ChatMessageKind kind = ChatMessageKind.text,
    String text = '',
    ChatAttachmentModel? attachment,
  }) => ChatMessageModel(
    id: '${session.id}-$id',
    sender: sender,
    kind: kind,
    sentAt: start.add(Duration(minutes: minutes)),
    text: text,
    attachment: attachment,
  );

  if (session.id == mockLiveSessionId) {
    return [
      msg(
        '1',
        ChatSender.peer,
        2,
        text: 'أهلًا خالد! جاهز نبدأ بدرس المتغيرات في Python؟',
      ),
      msg(
        '2',
        ChatSender.me,
        3,
        text: 'أكيد! أرسلت لك ملخص الدرس الأول وصورة توضيحية.',
      ),
      msg(
        '3',
        ChatSender.peer,
        4,
        kind: ChatMessageKind.voice,
        attachment: const ChatAttachmentModel(
          name: 'voice.m4a',
          sizeBytes: 84000,
          duration: Duration(seconds: 42),
        ),
      ),
      msg(
        '4',
        ChatSender.me,
        5,
        kind: ChatMessageKind.image,
        attachment: const ChatAttachmentModel(
          name: 'loop.png',
          sizeBytes: 240000,
        ),
      ),
      msg(
        '5',
        ChatSender.me,
        5,
        kind: ChatMessageKind.file,
        attachment: const ChatAttachmentModel(
          name: 'ملخص الدرس الأول.pdf',
          sizeBytes: 1258291,
        ),
      ),
      msg('6', ChatSender.peer, 6, kind: ChatMessageKind.screenshot),
    ];
  }
  if (session.status == SessionStatus.completed) {
    return [
      msg(
        '1',
        ChatSender.peer,
        58,
        text: 'شكرًا لك يا خالد على الشرح الواضح، استفدت كثيرًا!',
      ),
      msg('2', ChatSender.me, 59, text: 'العفو، وأنا استمتعت بالتعلم معك!'),
    ];
  }
  return const [];
}
