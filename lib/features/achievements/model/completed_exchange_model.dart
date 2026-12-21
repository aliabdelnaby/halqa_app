import 'package:equatable/equatable.dart';

/// تبادل مكتمل في سجل الإنجازات: ما علّمه الطالب، وما تعلّمه، ونقاطه.
class CompletedExchangeModel extends Equatable {
  const CompletedExchangeModel({
    required this.id,
    required this.peerUsername,
    required this.taughtSkill,
    required this.learnedSkill,
    required this.completedAt,
    this.points = pointsPerExchange,
  });

  factory CompletedExchangeModel.fromMap(Map<String, dynamic> map) =>
      CompletedExchangeModel(
        id: map['id'] as String,
        peerUsername: map['peer_username'] as String,
        taughtSkill: map['taught_skill'] as String,
        learnedSkill: map['learned_skill'] as String,
        completedAt: DateTime.parse(map['completed_at'] as String),
        points: map['points'] as int? ?? pointsPerExchange,
      );

  /// نقاط التبادل المكتمل في التصميم (للعرض فقط، والحساب الحقيقي للخادم).
  static const int pointsPerExchange = 100;

  final String id;
  final String peerUsername;
  final String taughtSkill;
  final String learnedSkill;
  final DateTime completedAt;
  final int points;

  Map<String, dynamic> toMap() => {
    'id': id,
    'peer_username': peerUsername,
    'taught_skill': taughtSkill,
    'learned_skill': learnedSkill,
    'completed_at': completedAt.toIso8601String(),
    'points': points,
  };

  @override
  List<Object?> get props => [
    id,
    peerUsername,
    taughtSkill,
    learnedSkill,
    completedAt,
    points,
  ];
}
