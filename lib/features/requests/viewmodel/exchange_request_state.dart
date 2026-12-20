import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/exchange_request_options_model.dart';

/// مراحل إرسال الطلب بعد ضغط الزر.
enum SubmitStatus { idle, submitting, success, failure }

/// حالة نموذج طلب التبادل.
class ExchangeRequestState extends Equatable {
  const ExchangeRequestState({
    this.status = LoadStatus.loading,
    this.options,
    this.teachSkill,
    this.learnSkill,
    this.date,
    this.startMinutes,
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

  final String message;
  final SubmitStatus submitStatus;

  /// الوقت المختار مضى (حين يكون اليوم هو اليوم الحالي).
  final bool isTimeInPast;

  /// موعد البداية الكامل عند اختيار اليوم والوقت.
  DateTime? get startsAt => switch ((date, startMinutes)) {
    (final d?, final m?) => d.add(Duration(minutes: m)),
    _ => null,
  };

  bool get canSubmit =>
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
    message,
    submitStatus,
    isTimeInPast,
  ];
}
