import 'package:equatable/equatable.dart';

import 'session_cancellation_model.dart';

/// حالة الجلسة: قادمة، أو مكتملة بعد أن يقيّمها الطالب، أو ملغاة قبل موعدها.
enum SessionStatus { upcoming, completed, cancelled }

/// مرحلة شات الجلسة في وقت معيّن.
enum SessionRoomPhase {
  /// قبل الموعد: رسالتان نصيتان للتنسيق، وتُفتح الكتابة قبله بـ 15 دقيقة.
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
    this.cancellation,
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
    cancellation: switch (map['cancellation']) {
      final Map<String, dynamic> c => SessionCancellationModel.fromMap(c),
      _ => null,
    },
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

  /// سبب الإلغاء، موجود فقط مع [SessionStatus.cancelled].
  final SessionCancellationModel? cancellation;

  DateTime get endsAt => startsAt.add(Duration(minutes: durationMinutes));

  String get peerHandle => peerUsername.isEmpty ? peerName : '@$peerUsername';

  /// ما يعلّمه الطالب الحالي وما يتعلّمه.
  String get myTeachSkill => iTeachFirst ? firstSkill : secondSkill;
  String get myLearnSkill => iTeachFirst ? secondSkill : firstSkill;

  /// الإلغاء مسموح للقادمة قبل بدايتها فقط؛ بعد البدء تُنهى وتُقيَّم.
  bool canCancelAt(DateTime now) =>
      status == SessionStatus.upcoming && now.isBefore(startsAt);

  /// تُفتح الكتابة كاملة قبل البداية بهذه المدة (مع إشعار التذكير)، وقبلها
  /// رسالتان نصيتان فقط لكل طرف، حتى لا يصير الشات قناة مفتوحة لأيام.
  /// القيم نفسها في مشغّل limit_early_messages على الخادم.
  static const writingOpensBefore = Duration(minutes: 15);
  static const earlyMessagesLimit = 2;

  DateTime get writingOpensAt => startsAt.subtract(writingOpensBefore);

  /// قبل فتح الكتابة الكاملة: نص فقط وبحد الرسائل.
  bool isEarlyAt(DateTime now) =>
      status == SessionStatus.upcoming && now.isBefore(writingOpensAt);

  /// مهلة الانتظار قبل أن يُسمح بـ«زميلي لم يحضر».
  static const noShowAfter = Duration(minutes: 15);

  /// «زميلي لم يحضر» بعد 15 دقيقة من البداية ما دامت لم تُقيَّم؛ والخادم
  /// يتحقق أيضاً أن الزميل لم يكتب منذ البداية.
  bool noShowAllowedAt(DateTime now) =>
      status == SessionStatus.upcoming &&
      !now.isBefore(startsAt.add(noShowAfter));

  bool get isNoShow => cancellation?.reason == SessionCancelReason.peerNoShow;

  /// انتهى وقتها ولم يقيّمها الطالب: تبقى في القادمة بزر «إنهاء الجلسة»
  /// حتى يقيّم، لأن التقييم إلزامي ولا تكتمل الجلسة دونه.
  bool awaitsRatingAt(DateTime now) =>
      status == SessionStatus.upcoming && !now.isBefore(endsAt);

  SessionRoomPhase phaseAt(DateTime now) {
    // الملغاة شاتها للقراءة فقط.
    if (status == SessionStatus.cancelled) return SessionRoomPhase.closed;
    if (status == SessionStatus.completed) {
      return now.isAfter(endsAt.add(openAfterEnd))
          ? SessionRoomPhase.closed
          : SessionRoomPhase.rated;
    }
    return now.isBefore(startsAt)
        ? SessionRoomPhase.upcoming
        : SessionRoomPhase.live;
  }

  /// أقرب لحظة بعد [now] تتغير فيها الغرفة: فتح الكتابة، والبداية (يظهر «إنهاء الجلسة»
  /// و«زميلي لم يحضر»)، وانتهاء مهلة الغياب، وقفل الشات بعد التقييم.
  /// null إن لم يبق تغيير.
  DateTime? nextChangeAfter(DateTime now) {
    final moments = [
      writingOpensAt,
      startsAt,
      startsAt.add(noShowAfter),
      endsAt.add(openAfterEnd),
    ]..sort();
    for (final at in moments) {
      if (at.isAfter(now)) return at;
    }
    return null;
  }

  SessionModel copyWith({
    SessionStatus? status,
    SessionCancellationModel? cancellation,
  }) => SessionModel(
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
    cancellation: cancellation ?? this.cancellation,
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
    'cancellation': cancellation?.toMap(),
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
    cancellation,
  ];
}
