import 'dart:async';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:just_audio/just_audio.dart';
import 'package:open_filex/open_filex.dart';
import 'package:record/record.dart';

import '../model/chat_message_model.dart';
import 'chat_media.dart';

/// أدوات الجهاز الحقيقية: record للتسجيل، وjust_audio للتشغيل، وimage_picker
/// للصور، وfile_picker لملفات PDF وOffice، وopen_filex لفتحها. ولقطات الشاشة من
/// كود أندرويد في `MainActivity` عبر قناة `halqa/screen_capture`.
class DeviceChatMedia implements ChatMedia {
  const DeviceChatMedia();

  @override
  VoiceRecorder createRecorder() => _DeviceVoiceRecorder();

  @override
  VoicePlayer createPlayer() => _DeviceVoicePlayer();

  @override
  Future<ChatAttachmentModel?> pick(AttachmentSource source) async {
    if (source == AttachmentSource.document) {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ChatAttachmentModel.documentExtensions,
      );
      if (files.isEmpty) return null;
      final file = files.first;
      return ChatAttachmentModel(
        name: file.name,
        sizeBytes: await file.length() ?? 0,
        path: file.path ?? file.uri.toString(),
      );
    }
    final image = await ImagePicker().pickImage(
      source: source == AttachmentSource.camera
          ? ImageSource.camera
          : ImageSource.gallery,
    );
    if (image == null) return null;
    return ChatAttachmentModel(
      name: image.name,
      sizeBytes: await image.length(),
      path: image.path,
    );
  }

  static const _screenCapture = EventChannel('halqa/screen_capture');

  @override
  Stream<void> get screenCaptures => _screenCapture
      .receiveBroadcastStream()
      // على iOS (لا كود له بعد) لا تتوفر القناة، فلا يظهر خطأ.
      .handleError((Object _) {});

  @override
  Future<FileOpenResult> open(String path) async {
    final result = await OpenFilex.open(path);
    return switch (result.type) {
      ResultType.done => FileOpenResult.opened,
      ResultType.noAppToOpen => FileOpenResult.noApp,
      _ => FileOpenResult.failed,
    };
  }
}

class _DeviceVoiceRecorder implements VoiceRecorder {
  final _recorder = AudioRecorder();

  @override
  Future<bool> start() async {
    if (!await _recorder.hasPermission()) return false;
    // مجلد الملفات المؤقتة للتطبيق؛ يُرفع الملف للخادم لاحقاً.
    final path =
        '${Directory.systemTemp.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _recorder.start(const RecordConfig(), path: path);
    return true;
  }

  @override
  Future<ChatAttachmentModel?> stop(Duration duration) async {
    final path = await _recorder.stop();
    if (path == null) return null;
    final file = File(path);
    return ChatAttachmentModel(
      name: file.uri.pathSegments.last,
      sizeBytes: await file.exists() ? await file.length() : 0,
      path: path,
      duration: duration,
    );
  }

  @override
  Future<void> cancel() => _recorder.cancel();

  @override
  Future<void> dispose() => _recorder.dispose();
}

class _DeviceVoicePlayer implements VoicePlayer {
  final _player = AudioPlayer();

  @override
  Stream<Duration> get position => _player.positionStream;

  @override
  Stream<void> get completed => _player.playerStateStream
      .where((s) => s.processingState == ProcessingState.completed)
      .map((_) {});

  @override
  Future<void> play(String path) async {
    await _player.setFilePath(path);
    // play لا ينتهي إلا مع نهاية المقطع، فلا ننتظره.
    unawaited(_player.play());
  }

  @override
  Future<void> pause() => _player.pause();

  @override
  Future<void> dispose() => _player.dispose();
}
