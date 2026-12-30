import 'package:halqa_app/features/sessions/data/chat_media.dart';
import 'package:halqa_app/features/sessions/model/chat_message_model.dart';

/// أدوات جهاز وهمية للاختبار: التسجيل ينجح دائماً، والاختيار يرجع مرفقاً
/// بحجم [pickSizeBytes] (أكبر من 10 ميجا لاختبار الرفض)، وفتح الملف يرجع
/// [openResult]، ولقطات الشاشة من [screenCaptures].
class FakeChatMedia implements ChatMedia {
  const FakeChatMedia({
    this.pickSizeBytes = 2048,
    this.micAllowed = true,
    this.openResult = FileOpenResult.opened,
    this.screenCaptures = const Stream<void>.empty(),
  });

  final int pickSizeBytes;
  final bool micAllowed;
  final FileOpenResult openResult;

  @override
  final Stream<void> screenCaptures;

  @override
  VoiceRecorder createRecorder() => _FakeRecorder(micAllowed);

  @override
  VoicePlayer createPlayer() => _FakePlayer();

  @override
  Future<FileOpenResult> open(String path) async => openResult;

  @override
  Future<ChatAttachmentModel?> pick(AttachmentSource source) async =>
      ChatAttachmentModel(
        name: source == AttachmentSource.document ? 'notes.pdf' : 'photo.jpg',
        sizeBytes: pickSizeBytes,
      );
}

class _FakeRecorder implements VoiceRecorder {
  _FakeRecorder(this.micAllowed);

  final bool micAllowed;

  @override
  Future<bool> start() async => micAllowed;

  @override
  Future<ChatAttachmentModel?> stop(Duration duration) async =>
      ChatAttachmentModel(
        name: 'voice.m4a',
        sizeBytes: 1024,
        duration: duration,
      );

  @override
  Future<void> cancel() async {}

  @override
  Future<void> dispose() async {}
}

class _FakePlayer implements VoicePlayer {
  @override
  Stream<Duration> get position => const Stream.empty();

  @override
  Stream<void> get completed => const Stream.empty();

  @override
  Future<void> play(String path) async {}

  @override
  Future<void> pause() async {}

  @override
  Future<void> dispose() async {}
}
