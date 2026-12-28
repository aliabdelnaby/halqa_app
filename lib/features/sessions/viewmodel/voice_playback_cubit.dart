import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/chat_media.dart';
import '../model/chat_message_model.dart';
import 'voice_playback_state.dart';

/// تشغيل رسالة صوتية واحدة في الشات. الرسائل الوهمية بلا ملف تُحاكى
/// بعدّاد حتى يظهر التقدم في العرض.
class VoicePlaybackCubit extends Cubit<VoicePlaybackState> {
  VoicePlaybackCubit(this._player) : super(const VoicePlaybackState()) {
    _subs = [
      _player.position.listen((p) {
        if (state.playingId != null) _emit(state.playingId, p);
      }),
      _player.completed.listen((_) => _emit(null, Duration.zero)),
    ];
  }

  static const _simulationStep = Duration(milliseconds: 250);

  final VoicePlayer _player;
  late final List<StreamSubscription<void>> _subs;
  Timer? _simulation;

  Future<void> toggle(ChatMessageModel message) async {
    final playingThis = state.playingId == message.id;
    await _stop();
    if (playingThis) return;
    final voice = message.attachment;
    if (voice == null) return;
    _emit(message.id, Duration.zero);
    if (voice.path.isEmpty) {
      _simulate(voice.duration ?? Duration.zero);
      return;
    }
    try {
      await _player.play(voice.path);
    } catch (_) {
      _emit(null, Duration.zero);
    }
  }

  void _simulate(Duration total) {
    _simulation = Timer.periodic(_simulationStep, (timer) {
      final next = state.position + _simulationStep;
      if (next >= total) {
        timer.cancel();
        _emit(null, Duration.zero);
      } else {
        _emit(state.playingId, next);
      }
    });
  }

  Future<void> _stop() async {
    _simulation?.cancel();
    if (state.playingId != null) {
      _emit(null, Duration.zero);
      await _player.pause();
    }
  }

  void _emit(String? id, Duration position) {
    if (!isClosed) emit(VoicePlaybackState(playingId: id, position: position));
  }

  @override
  Future<void> close() async {
    _simulation?.cancel();
    for (final s in _subs) {
      await s.cancel();
    }
    await _player.dispose();
    return super.close();
  }
}
