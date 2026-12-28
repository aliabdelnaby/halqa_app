import 'package:equatable/equatable.dart';

/// حالة الجلسة: قادمة، أو مكتملة بعد أن يقيّمها الطالب.
enum SessionStatus { upcoming, completed }

/// مرحلة شات الجلسة في وقت معيّن.
enum SessionRoomPhase {
  /// قبل الموعد: الكتابة مسموحة لتجهيز الأهداف والملفات.
  upcoming,

  /// من بداية الموعد حتى يقيّم الطالب: يظهر «إنهاء الجلسة».
  live,

  /// بعد التقييم وحتى 24 ساعة من نهاية الجلسة.
  rated,

  /// بعد ذلك: للقراءة فقط.
  closed,
}

/// جلسة تبادل ثنائية إلكترونية داخل المنصة بين الطالب الحالي وزميل.
class SessionModel extends Equatable {
  const SessionModel({
    required this.id,
    required this.peerName,
    required this.firstSkill,
    required this.secondSkill,
    required this.startsAt,
    this.peerId = '',
    this.peerUsername = '',
    this.iTeachFirst = true,
    this.durationMinutes = 60,
    this.goals = const [],
    this.status = SessionStatus.upcoming,
  });

  factory SessionModel.fromMap(Map<String, dynamic> map) => SessionModel(
    id: map['id'] as String,
    peerId: map['peer_id'] as String? ?? '',
    peerName: map['peer_name'] as String,
    peerUsername: map['peer_username'] as String? ?? '',
    firstSkill: map['first_skill'] as String,
    secondSkill: map['second_skill'] as String,
    iTeachFirst: map['i_teach_first'] as bool? ?? true,
    startsAt: DateTime.parse(map['starts_at'] as String).toLocal(),
    durationMinutes: map['duration_minutes'] as int? ?? 60,
    goals: [for (final g in map['goals'] as List? ?? const []) g as String],
    status: SessionStatus.values.byName(map['status'] as String),
  );

  /// المدة التي يبقى فيها الشات مفتوحاً للكتابة بعد نهاية الجلسة.
  static const openAfterEnd = Duration(hours: 24);

  final String id;
  final String peerId;
  final String peerName;

  /// اسم المستخدم الظاهر في الشات، وإلا يظهر الاسم.
  final String peerUsername;

  /// مهارة مرسل الطلب (تُعلَّم أولاً)، ثم مهارة المستلم.
  final String firstSkill;
  final String secondSkill;

  /// الطالب الحالي هو مرسل الطلب فيعلّم أولاً، وإلا يبدأ زميله.
  final bool iTeachFirst;
  final DateTime startsAt;
  final int durationMinutes;

  /// ما سيتناوله الطرفان، يكتبه مرسل الطلب للجزأين (عناوين بلا مدد).
  final List<String> goals;
  final SessionStatus status;

  DateTime get endsAt => startsAt.add(Duration(minutes: durationMinutes));

  String get peerHandle => peerUsername.isEmpty ? peerName : '@$peerUsername';

  /// ما يعلّمه الطالب الحالي وما يتعلّمه.
  String get myTeachSkill => iTeachFirst ? firstSkill : secondSkill;
  String get myLearnSkill => iTeachFirst ? secondSkill : firstSkill;

  SessionRoomPhase phaseAt(DateTime now) {
    if (status == SessionStatus.completed) {
      return now.isAfter(endsAt.add(openAfterEnd))
          ? SessionRoomPhase.closed
          : SessionRoomPhase.rated;
    }
    return now.isBefore(startsAt)
        ? SessionRoomPhase.upcoming
        : SessionRoomPhase.live;
  }

  SessionModel copyWith({SessionStatus? status}) => SessionModel(
    id: id,
    peerId: peerId,
    peerName: peerName,
    peerUsername: peerUsername,
    firstSkill: firstSkill,
    secondSkill: secondSkill,
    iTeachFirst: iTeachFirst,
    startsAt: startsAt,
    durationMinutes: durationMinutes,
    goals: goals,
    status: status ?? this.status,
  );

  Map<String, dynamic> toMap() => {
    'id': id,
    'peer_id': peerId,
    'peer_name': peerName,
    'peer_username': peerUsername,
    'first_skill': firstSkill,
    'second_skill': secondSkill,
    'i_teach_first': iTeachFirst,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'duration_minutes': durationMinutes,
    'goals': goals,
    'status': status.name,
  };

  @override
  List<Object?> get props => [
    id,
    peerId,
    peerName,
    peerUsername,
    firstSkill,
    secondSkill,
    iTeachFirst,
    startsAt,
    durationMinutes,
    goals,
    status,
  ];
}
