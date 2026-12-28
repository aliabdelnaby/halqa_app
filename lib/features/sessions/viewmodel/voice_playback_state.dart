import 'package:equatable/equatable.dart';

/// الرسالة الصوتية التي تعمل الآن وموضعها.
class VoicePlaybackState extends Equatable {
  const VoicePlaybackState({this.playingId, this.position = Duration.zero});

  final String? playingId;
  final Duration position;

  @override
  List<Object?> get props => [playingId, position];
}
