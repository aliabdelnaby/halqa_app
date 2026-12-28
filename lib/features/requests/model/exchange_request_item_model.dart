import 'package:equatable/equatable.dart';

import '../../auth/model/student_profile_model.dart';
import 'rejection_reason_model.dart';

/// اتجاه الطلب بالنسبة للطالب الحالي.
enum RequestDirection { incoming, sent }

/// حالة الطلب: المستلم يقبل التبادل والموعد معاً أو يرفض الطلب كاملاً،
/// والمرسل يلغيه ما دام ينتظر، وينتهي وحده إن جاء موعده بلا رد.
enum RequestStatus { pending, accepted, rejected, cancelled, expired }

/// طلب تبادل في قائمة «طلبات التبادل»، والمهارتان من وجهة نظر الطالب الحالي.
class ExchangeRequestItemModel extends Equatable {
  const ExchangeRequestItemModel({
    required this.id,
    required this.direction,
    required this.peerName,
    required this.peerStage,
    required this.peerGrade,
    required this.myTeachSkill,
    required this.myLearnSkill,
    required this.startsAt,
    this.goals = const [],
    this.status = RequestStatus.pending,
    this.rejection,
  });

  factory ExchangeRequestItemModel.fromMap(Map<String, dynamic> map) =>
      ExchangeRequestItemModel(
        id: map['id'] as String,
        direction: RequestDirection.values.byName(map['direction'] as String),
        peerName: map['peer_name'] as String,
        peerStage: EducationStage.values.byName(map['peer_stage'] as String),
        peerGrade: map['peer_grade'] as int,
        myTeachSkill: map['my_teach_skill'] as String,
        myLearnSkill: map['my_learn_skill'] as String,
        startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
        goals: [for (final g in map['goals'] as List? ?? const []) g as String],
        status: RequestStatus.values.byName(map['status'] as String),
        rejection: switch (map['rejection']) {
          final Map<String, dynamic> r => RejectionReasonModel.fromMap(r),
          _ => null,
        },
      );

  final String id;
  final RequestDirection direction;
  final String peerName;
  final EducationStage peerStage;
  final int peerGrade;

  /// المهارة التي يعلّمها الطالب الحالي، والتي يتعلمها من زميله.
  final String myTeachSkill;
  final String myLearnSkill;

  /// موعد الجلسة الأولى (المقترح، أو المؤكد بعد القبول).
  final DateTime startsAt;

  /// أهداف الجلسة كما كتبها مرسل الطلب، وتنتقل للجلسة عند القبول.
  final List<String> goals;
  final RequestStatus status;

  /// سبب الرفض، موجود فقط مع [RequestStatus.rejected].
  final RejectionReasonModel? rejection;

  bool get isIncoming => direction == RequestDirection.incoming;

  /// الحالة الظاهرة في وقت معيّن: المنتظر الذي جاء موعده يصبح منتهياً.
  /// في Supabase يحددها الخادم، والوهمي يحسبها عند القراءة.
  ExchangeRequestItemModel resolvedAt(DateTime now) =>
      status == RequestStatus.pending && !startsAt.isAfter(now)
      ? copyWith(status: RequestStatus.expired)
      : this;

  ExchangeRequestItemModel copyWith({
    RequestStatus? status,
    RejectionReasonModel? rejection,
  }) => ExchangeRequestItemModel(
    id: id,
    direction: direction,
    peerName: peerName,
    peerStage: peerStage,
    peerGrade: peerGrade,
    myTeachSkill: myTeachSkill,
    myLearnSkill: myLearnSkill,
    startsAt: startsAt,
    goals: goals,
    status: status ?? this.status,
    rejection: rejection ?? this.rejection,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'direction': direction.name,
    'peer_name': peerName,
    'peer_stage': peerStage.name,
    'peer_grade': peerGrade,
    'my_teach_skill': myTeachSkill,
    'my_learn_skill': myLearnSkill,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'goals': goals,
    'status': status.name,
    'rejection': rejection?.toMap(),
  };

  @override
  List<Object?> get props => [
    id,
    direction,
    peerName,
    peerStage,
    peerGrade,
    myTeachSkill,
    myLearnSkill,
    startsAt,
    goals,
    status,
    rejection,
  ];
}
