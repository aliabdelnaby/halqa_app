import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/admin_student_details_model.dart';

/// حالة صفحة «بيانات الطالب»، و[isBusy] أثناء الإيقاف أو تعديل الصف.
class AdminStudentState extends Equatable {
  const AdminStudentState({
    this.status = LoadStatus.loading,
    this.details,
    this.isBusy = false,
  });

  final LoadStatus status;
  final AdminStudentDetailsModel? details;
  final bool isBusy;

  AdminStudentState copyWith({
    LoadStatus? status,
    AdminStudentDetailsModel? details,
    bool? isBusy,
  }) => AdminStudentState(
    status: status ?? this.status,
    details: details ?? this.details,
    isBusy: isBusy ?? this.isBusy,
  );

  @override
  List<Object?> get props => [status, details, isBusy];
}
