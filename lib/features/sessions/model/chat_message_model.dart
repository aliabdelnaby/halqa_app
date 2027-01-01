import 'package:equatable/equatable.dart';

/// مرسل الرسالة بالنسبة للطالب الحالي.
enum ChatSender { me, peer }

/// نوع الرسالة: نص، أو رسالة صوتية، أو صورة، أو ملف (PDF أو Office)، أو
/// تنبيه «أخذ لقطة شاشة» يظهر للطرفين كسطر نظام.
enum ChatMessageKind { text, voice, image, file, screenshot }

/// مرفق رسالة: ملف على الجهاز (أو رابط بعد ربط الخادم) بحجمه، ومدته للصوت.
/// المسار الفارغ في البيانات الوهمية يعني مرفقاً للعرض فقط.
class ChatAttachmentModel extends Equatable {
  const ChatAttachmentModel({
    required this.name,
    required this.sizeBytes,
    this.path = '',
    this.duration,
  });

  factory ChatAttachmentModel.fromMap(Map<String, dynamic> map) =>
      ChatAttachmentModel(
        name: map['name'] as String,
        sizeBytes: map['size_bytes'] as int,
        path: map['path'] as String? ?? '',
        duration: switch (map['duration_ms']) {
          final int ms => Duration(milliseconds: ms),
          _ => null,
        },
      );

  /// أقصى حجم للملف الواحد، وأقصى مدة للرسالة الصوتية.
  static const maxBytes = 10 * 1024 * 1024;
  static const maxVoice = Duration(minutes: 2);

  /// امتدادات ملفات PDF وOffice المسموحة.
  static const documentExtensions = [
    'pdf',
    'doc',
    'docx',
    'ppt',
    'pptx',
    'xls',
    'xlsx',
  ];

  final String name;
  final int sizeBytes;
  final String path;
  final Duration? duration;

  bool get isTooLarge => sizeBytes > maxBytes;

  Map<String, dynamic> toMap() => {
    'name': name,
    'size_bytes': sizeBytes,
    'path': path,
    'duration_ms': duration?.inMilliseconds,
  };

  @override
  List<Object?> get props => [name, sizeBytes, path, duration];
}

/// رسالة في شات الجلسة.
class ChatMessageModel extends Equatable {
  /// أقصى طول للرسالة النصية، كقيد `session_messages.body` على الخادم.
  static const maxTextLength = 1000;

  /// رسائل الصفحة الواحدة: الشات يفتح على آخرها، والأقدم عند التمرير لأعلى.
  static const pageSize = 50;

  const ChatMessageModel({
    required this.id,
    required this.sender,
    required this.kind,
    required this.sentAt,
    this.text = '',
    this.attachment,
  });

  factory ChatMessageModel.fromMap(Map<String, dynamic> map) =>
      ChatMessageModel(
        id: map['id'] as String,
        sender: ChatSender.values.byName(map['sender'] as String),
        kind: ChatMessageKind.values.byName(map['kind'] as String),
        sentAt: DateTime.parse(map['sent_at'] as String).toLocal(),
        text: map['text'] as String? ?? '',
        attachment: switch (map['attachment']) {
          final Map<String, dynamic> a => ChatAttachmentModel.fromMap(a),
          _ => null,
        },
      );

  final String id;
  final ChatSender sender;
  final ChatMessageKind kind;
  final DateTime sentAt;
  final String text;
  final ChatAttachmentModel? attachment;

  bool get isMine => sender == ChatSender.me;

  Map<String, dynamic> toMap() => {
    'id': id,
    'sender': sender.name,
    'kind': kind.name,
    'sent_at': sentAt.toUtc().toIso8601String(),
    'text': text,
    'attachment': attachment?.toMap(),
  };

  @override
  List<Object?> get props => [id, sender, kind, sentAt, text, attachment];
}
