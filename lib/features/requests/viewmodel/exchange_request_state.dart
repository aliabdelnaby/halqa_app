import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../sessions/model/chat_contact_filter.dart';
import '../model/exchange_request_options_model.dart';

/// مراحل إرسال الطلب بعد ضغط الزر. [duplicate] و[conflict] رفض الخادم
/// لطلب منتظر آخر مع الزميل أو لموعد يتداخل مع جلسة قادمة.
enum SubmitStatus {
  idle,
  submitting,
  success,
  failure,
  duplicate,
  conflict,
  tooManyPending,
}

/// حالة نموذج طلب التبادل.
class ExchangeRequestState extends Equatable {
  const ExchangeRequestState({
    this.status = LoadStatus.loading,
    this.options,
    this.teachSkill,
    this.learnSkill,
    this.date,
    this.startMinutes,
    this.goals = const [],
    this.message = '',
    this.submitStatus = SubmitStatus.idle,
    this.isTimeInPast = false,
  });

  final LoadStatus status;
  final ExchangeRequestOptionsModel? options;

  /// اسما المهارتين المختارتين.
  final String? teachSkill;
  final String? learnSkill;

  /// يوم الجلسة (بلا وقت)، ووقت البداية بالدقائق من منتصف الليل.
  final DateTime? date;
  final int? startMinutes;

  /// أهداف الجلسة كما كُتبت في الحقول (قد يكون بعضها فارغاً).
  final List<String> goals;

  final String message;
  final SubmitStatus submitStatus;

  /// الوقت المختار مضى (حين يكون اليوم هو اليوم الحالي).
  final bool isTimeInPast;

  /// موعد البداية الكامل عند اختيار اليوم والوقت.
  DateTime? get startsAt => switch ((date, startMinutes)) {
    (final d?, final m?) => d.add(Duration(minutes: m)),
    _ => null,
  };

  /// الأهداف المكتوبة فعلاً بعد حذف الفراغات.
  List<String> get filledGoals => [
    for (final g in goals)
      if (g.trim() case final t when t.isNotEmpty) t,
  ];

  // الأهداف والرسالة يقرؤها الزميل قبل أي جلسة، فلا وسيلة تواصل فيها.
  /// ترتيب حقول الأهداف التي فيها رقم جوال أو رابط أو بريد.
  Set<int> get contactGoalIndexes => {
    for (final (i, g) in goals.indexed)
      if (ChatContactFilter.hasContactInfo(g)) i,
  };

  bool get messageHasContact => ChatContactFilter.hasContactInfo(message);

  bool get canSubmit =>
      filledGoals.isNotEmpty &&
      contactGoalIndexes.isEmpty &&
      !messageHasContact &&
      teachSkill != null &&
      learnSkill != null &&
      startsAt != null &&
      !isTimeInPast &&
      submitStatus != SubmitStatus.submitting;

  ExchangeRequestState copyWith({
    LoadStatus? status,
    ExchangeRequestOptionsModel? options,
    String? teachSkill,
    String? learnSkill,
    DateTime? date,
    int? startMinutes,
    List<String>? goals,
    String? message,
    SubmitStatus? submitStatus,
    bool? isTimeInPast,
  }) => ExchangeRequestState(
    status: status ?? this.status,
    options: options ?? this.options,
    teachSkill: teachSkill ?? this.teachSkill,
    learnSkill: learnSkill ?? this.learnSkill,
    date: date ?? this.date,
    startMinutes: startMinutes ?? this.startMinutes,
    goals: goals ?? this.goals,
    message: message ?? this.message,
    submitStatus: submitStatus ?? this.submitStatus,
    isTimeInPast: isTimeInPast ?? this.isTimeInPast,
  );

  @override
  List<Object?> get props => [
    status,
    options,
    teachSkill,
    learnSkill,
    date,
    startMinutes,
    goals,
    message,
    submitStatus,
    isTimeInPast,
  ];
}
