import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import '../model/session_rating_model.dart';

/// شات الجلسة وتقييمها. الرسائل والمرفقات بين طرفي التبادل فقط.
abstract interface class SessionRoomRepository {
  Future<SessionModel> fetchSession(String sessionId);

  /// الأقدم أولاً.
  Future<List<ChatMessageModel>> fetchMessages(String sessionId);

  /// الرسائل الجديدة لحظة وصولها (من الزميل، وقد تصل رسائلي أيضاً فتُتجاهل
  /// المكررة بمعرّفها).
  Stream<ChatMessageModel> watchMessages(String sessionId);

  /// يرسل نصاً أو مرفقاً ويرجع الرسالة كما حُفظت. يرمي
  /// [ContactNotAllowedException] لنص فيه رقم أو رابط أو بريد.
  Future<ChatMessageModel> sendMessage(
    String sessionId, {
    required ChatMessageKind kind,
    String text = '',
    ChatAttachmentModel? attachment,
  });

  /// تقييم الطالب يُنهي الجلسة من جهته ويحسب التبادل.
  Future<void> rateSession(String sessionId, SessionRatingModel rating);

  /// «زميلي لم يحضر»: تُلغى الجلسة بلا نقاط ويصل للزميل إشعار.
  Future<void> reportNoShow(String sessionId);
}

/// النص فيه وسيلة تواصل (رقم أو رابط أو بريد)، فرفضه الخادم.
class ContactNotAllowedException implements Exception {
  const ContactNotAllowedException();
}
