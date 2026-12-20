import 'package:equatable/equatable.dart';

/// طلب تبادل ثنائي: مهارة يعلّمها المرسل، ومهارة يتعلمها من زميله،
/// وموعد واحد للجلسة الأولى بمدة ثابتة، ورسالة اختيارية.
class ExchangeRequestModel extends Equatable {
  const ExchangeRequestModel({
    required this.peerId,
    required this.teachSkill,
    required this.learnSkill,
    required this.startsAt,
    this.message,
  });

  /// مدة الجلسة ثابتة حسب قواعد المنتج.
  static const int sessionMinutes = 60;

  /// أبعد موعد يمكن اقتراحه من اليوم.
  static const int maxDaysAhead = 30;

  /// أقصى طول للرسالة الاختيارية.
  static const int maxMessageLength = 300;

  final String peerId;
  final String teachSkill;
  final String learnSkill;
  final DateTime startsAt;
  final String? message;

  Map<String, dynamic> toMap() => {
    'peer_id': peerId,
    'teach_skill': teachSkill,
    'learn_skill': learnSkill,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'duration_minutes': sessionMinutes,
    'message': message,
  };

  @override
  List<Object?> get props => [
    peerId,
    teachSkill,
    learnSkill,
    startsAt,
    message,
  ];
}
