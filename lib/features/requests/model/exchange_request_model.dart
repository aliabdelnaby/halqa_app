import 'package:equatable/equatable.dart';

/// طلب تبادل ثنائي: مهارة يعلّمها المرسل، ومهارة يتعلمها من زميله،
/// وموعد واحد للجلسة الأولى بمدة ثابتة، وأهداف الجلسة (إلزامية حتى يستعد
/// الطرفان)، ورسالة اختيارية.
class ExchangeRequestModel extends Equatable {
  const ExchangeRequestModel({
    required this.peerId,
    required this.teachSkill,
    required this.learnSkill,
    required this.startsAt,
    required this.goals,
    this.message,
  });

  /// مدة الجلسة ثابتة حسب قواعد المنتج.
  static const int sessionMinutes = 60;

  /// أبعد موعد يمكن اقتراحه من اليوم.
  static const int maxDaysAhead = 30;

  /// أهداف الجلسة: هدف واحد على الأقل وثلاثة على الأكثر، بطول محدود.
  static const int maxGoals = 3;
  static const int maxGoalLength = 80;

  /// أقصى عدد للطلبات المرسلة المنتظرة في وقت واحد (والخادم يفرضه).
  static const int maxPendingSent = 5;

  /// أقصى طول للرسالة الاختيارية.
  static const int maxMessageLength = 300;

  final String peerId;
  final String teachSkill;
  final String learnSkill;
  final DateTime startsAt;

  /// ما سيتناوله الطرفان في الجلسة (للجزأين)، عناوين بلا مدد.
  final List<String> goals;
  final String? message;

  Map<String, dynamic> toMap() => {
    'peer_id': peerId,
    'teach_skill': teachSkill,
    'learn_skill': learnSkill,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'duration_minutes': sessionMinutes,
    'goals': goals,
    'message': message,
  };

  @override
  List<Object?> get props => [
    peerId,
    teachSkill,
    learnSkill,
    startsAt,
    goals,
    message,
  ];
}
