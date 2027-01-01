import '../../../core/utils/paged_items.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import '../model/session_rating_model.dart';

/// شات الجلسة وتقييمها. الرسائل والمرفقات بين طرفي التبادل فقط.
abstract interface class SessionRoomRepository {
  Future<SessionModel> fetchSession(String sessionId);

  /// آخر [limit] رسالة قبل [before] (أو الأحدث بلا [before])، مرتبة الأقدم
  /// أولاً، و`hasMore` إن بقي أقدم منها.
  Future<PageResult<ChatMessageModel>> fetchMessages(
    String sessionId, {
    DateTime? before,
    int limit = ChatMessageModel.pageSize,
  });

  /// الرسائل الجديدة لحظة وصولها (من الزميل، وقد تصل رسائلي أيضاً فتُتجاهل
  /// المكررة بمعرّفها).
  Stream<ChatMessageModel> watchMessages(String sessionId);

  /// يرسل نصاً أو مرفقاً ويرجع الرسالة كما حُفظت. يرمي
  /// [ContactNotAllowedException] لنص فيه رقم أو رابط أو بريد، و
  /// [EarlyChatLimitException] لما يتجاوز حد ما قبل فتح الكتابة.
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

  /// نص فيه وسيلة تواصل منعه الفلتر قبل الإرسال: يُسجَّل فيصل للمدير تنبيه
  /// إن تكرر. لا يرمي، لأن فشله لا يخص الطالب.
  Future<void> logContactAttempt();
}

/// النص فيه وسيلة تواصل (رقم أو رابط أو بريد)، فرفضه الخادم.
class ContactNotAllowedException implements Exception {
  const ContactNotAllowedException();
}

/// قبل فتح الكتابة: مرفق أو صوت ([textOnly])، أو تجاوز حد الرسائل النصية.
class EarlyChatLimitException implements Exception {
  const EarlyChatLimitException({this.textOnly = false});

  final bool textOnly;
}
