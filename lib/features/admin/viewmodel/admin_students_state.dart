import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/model/registration_model.dart';
import '../model/admin_student_model.dart';

/// شرائح تصفية قائمة الطلاب.
enum AdminStudentFilter { all, male, female, suspended }

/// حالة قائمة الطلاب: كلهم، والبحث، والشريحة المختارة.
class AdminStudentsState extends Equatable {
  const AdminStudentsState({
    this.status = LoadStatus.loading,
    this.students = const [],
    this.query = '',
    this.filter = AdminStudentFilter.all,
  });

  final LoadStatus status;
  final List<AdminStudentModel> students;
  final String query;
  final AdminStudentFilter filter;

  List<AdminStudentModel> get visible => [
    for (final s in students)
      if (s.matches(query) && _passes(s)) s,
  ];

  bool _passes(AdminStudentModel s) => switch (filter) {
    AdminStudentFilter.all => true,
    AdminStudentFilter.male => s.gender == StudentGender.male,
    AdminStudentFilter.female => s.gender == StudentGender.female,
    AdminStudentFilter.suspended => s.suspended,
  };

  AdminStudentsState copyWith({
    LoadStatus? status,
    List<AdminStudentModel>? students,
    String? query,
    AdminStudentFilter? filter,
  }) => AdminStudentsState(
    status: status ?? this.status,
    students: students ?? this.students,
    query: query ?? this.query,
    filter: filter ?? this.filter,
  );

  @override
  List<Object?> get props => [status, students, query, filter];
}
