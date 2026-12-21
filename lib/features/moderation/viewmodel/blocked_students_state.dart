import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/blocked_student_model.dart';

/// حالة قائمة الطلاب المحظورين، ومعرّف من يُلغى حظره الآن.
class BlockedStudentsState extends Equatable {
  const BlockedStudentsState({
    this.status = LoadStatus.loading,
    this.students = const [],
    this.unblockingId,
  });

  final LoadStatus status;
  final List<BlockedStudentModel> students;
  final String? unblockingId;

  BlockedStudentsState copyWith({
    LoadStatus? status,
    List<BlockedStudentModel>? students,
    String? Function()? unblockingId,
  }) => BlockedStudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    unblockingId: unblockingId != null ? unblockingId() : this.unblockingId,
  );

  @override
  List<Object?> get props => [status, students, unblockingId];
}
