import 'package:equatable/equatable.dart';

/// حالة الجلسة: قادمة أو مكتملة.
enum SessionStatus { upcoming, completed }

/// هدف من أهداف الجلسة ومدته.
class SessionGoalModel extends Equatable {
  const SessionGoalModel({required this.title, required this.minutes});

  factory SessionGoalModel.fromMap(Map<String, dynamic> map) =>
      SessionGoalModel(
        title: map['title'] as String,
        minutes: map['minutes'] as int,
      );

  final String title;
  final int minutes;

  Map<String, dynamic> toMap() => {'title': title, 'minutes': minutes};

  @override
  List<Object?> get props => [title, minutes];
}

/// جلسة تبادل ثنائية إلكترونية داخل المنصة بين الطالب الحالي وزميل.
class SessionModel extends Equatable {
  const SessionModel({
    required this.id,
    required this.peerName,
    required this.firstSkill,
    required this.secondSkill,
    required this.startsAt,
    this.durationMinutes = 60,
    this.goals = const [],
    this.status = SessionStatus.upcoming,
  });

  factory SessionModel.fromMap(Map<String, dynamic> map) => SessionModel(
    id: map['id'] as String,
    peerName: map['peer_name'] as String,
    firstSkill: map['first_skill'] as String,
    secondSkill: map['second_skill'] as String,
    startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
    durationMinutes: map['duration_minutes'] as int? ?? 60,
    goals: [
      for (final g in map['goals'] as List? ?? const [])
        SessionGoalModel.fromMap(g as Map<String, dynamic>),
    ],
    status: SessionStatus.values.byName(map['status'] as String),
  );

  final String id;
  final String peerName;

  /// مهارة مرسل الطلب (تُعلَّم أولاً)، ثم مهارة المستلم.
  final String firstSkill;
  final String secondSkill;
  final DateTime startsAt;
  final int durationMinutes;
  final List<SessionGoalModel> goals;
  final SessionStatus status;

  Map<String, dynamic> toMap() => {
    'id': id,
    'peer_name': peerName,
    'first_skill': firstSkill,
    'second_skill': secondSkill,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'duration_minutes': durationMinutes,
    'goals': [for (final g in goals) g.toMap()],
    'status': status.name,
  };

  @override
  List<Object?> get props => [
    id,
    peerName,
    firstSkill,
    secondSkill,
    startsAt,
    durationMinutes,
    goals,
    status,
  ];
}
