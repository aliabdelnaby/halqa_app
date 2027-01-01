import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../model/admin_student_model.dart';

export '../model/admin_student_model.dart' show AdminStudentFilter;

/// حالة قائمة الطلاب: الصفحات المحمّلة للبحث والشريحة الحاليين، وعدد كل
/// الطلاب للرأس.
class AdminStudentsState extends Equatable {
  const AdminStudentsState({
    this.status = LoadStatus.loading,
    this.page = const PagedItems(),
    this.total = 0,
    this.query = '',
    this.filter = AdminStudentFilter.all,
  });

  final LoadStatus status;
  final PagedItems<AdminStudentModel> page;
  final int total;
  final String query;
  final AdminStudentFilter filter;

  List<AdminStudentModel> get students => page.items;

  AdminStudentsState copyWith({
    LoadStatus? status,
    PagedItems<AdminStudentModel>? page,
    int? total,
    String? query,
    AdminStudentFilter? filter,
  }) => AdminStudentsState(
    status: status ?? this.status,
    page: page ?? this.page,
    total: total ?? this.total,
    query: query ?? this.query,
    filter: filter ?? this.filter,
  );

  @override
  List<Object?> get props => [status, page, total, query, filter];
}
