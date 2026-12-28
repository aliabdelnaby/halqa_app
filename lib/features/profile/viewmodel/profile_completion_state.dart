import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/profile_completion_model.dart';
import '../model/student_account_model.dart';
import '../model/weekly_availability_model.dart';

/// حالة صفحة إكمال الملف: الحساب (للخطوات) والأوقات المختارة.
class ProfileCompletionState extends Equatable {
  const ProfileCompletionState({
    this.status = LoadStatus.loading,
    this.account,
    this.availability = const WeeklyAvailabilityModel(),
    this.saveFailed = false,
  });

  final LoadStatus status;
  final StudentAccountModel? account;
  final WeeklyAvailabilityModel availability;

  /// فشل حفظ آخر اختيار فأُعيد الجدول كما كان، لتظهر رسالة.
  final bool saveFailed;

  ProfileCompletionModel? get completion => switch (account) {
    final account? => ProfileCompletionModel(
      account: account,
      availability: availability,
    ),
    null => null,
  };

  ProfileCompletionState copyWith({
    LoadStatus? status,
    StudentAccountModel? account,
    WeeklyAvailabilityModel? availability,
    bool saveFailed = false,
  }) => ProfileCompletionState(
    status: status ?? this.status,
    account: account ?? this.account,
    availability: availability ?? this.availability,
    saveFailed: saveFailed,
  );

  @override
  List<Object?> get props => [status, account, availability, saveFailed];
}
