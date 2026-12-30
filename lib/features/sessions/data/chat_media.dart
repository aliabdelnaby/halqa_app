import '../model/chat_message_model.dart';

/// مصدر المرفق في لوحة «إرسال مرفق».
enum AttachmentSource { gallery, camera, document }

/// نتيجة فتح ملف مرفق في تطبيق على الجهاز.
enum FileOpenResult { opened, noApp, failed }

/// تسجيل رسالة صوتية واحدة.
abstract interface class VoiceRecorder {
  /// يبدأ التسجيل، ويرجع false إن رُفض إذن الميكروفون.
  Future<bool> start();

  /// يوقف التسجيل ويرجع الملف بمدته، أو null إن تعذّر.
  Future<ChatAttachmentModel?> stop(Duration duration);

  Future<void> cancel();

  Future<void> dispose();
}

/// تشغيل الرسائل الصوتية، رسالة واحدة في كل مرة.
abstract interface class VoicePlayer {
  /// موضع التشغيل أثناء العمل.
  Stream<Duration> get position;

  /// يُطلق عند انتهاء المقطع.
  Stream<void> get completed;

  Future<void> play(String path);

  Future<void> pause();

  Future<void> dispose();
}

/// أدوات الجهاز في شات الجلسة (الميكروفون والسماعة والمعرض والملفات)، خلف
/// واجهة حتى تُستبدل في الاختبارات.
abstract interface class ChatMedia {
  VoiceRecorder createRecorder();

  VoicePlayer createPlayer();

  /// يرجع المرفق المختار، أو null إن أُلغي الاختيار.
  Future<ChatAttachmentModel?> pick(AttachmentSource source);

  /// يفتح الملف في تطبيق قارئ على الجهاز (PDF أو Office).
  Future<FileOpenResult> open(String path);

  /// يُطلق كلما أخذ الطالب لقطة للشاشة (أندرويد 14 أو أحدث فقط، والأقدم
  /// لا يُطلق شيئاً).
  Stream<void> get screenCaptures;
}
