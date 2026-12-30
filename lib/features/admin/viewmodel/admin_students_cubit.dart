import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import 'admin_students_state.dart';

/// قائمة الطلاب عند المدير: التحميل، والبحث، والتصفية (في الجهاز).
class AdminStudentsCubit extends Cubit<AdminStudentsState> {
  AdminStudentsCubit(this._repository, {AdminStudentFilter? filter})
    : super(AdminStudentsState(filter: filter ?? AdminStudentFilter.all));

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث وللرجوع من صفحة الطالب: تبقى القائمة الظاهرة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final students = await _repository.fetchStudents();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, students: students));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void selectFilter(AdminStudentFilter filter) =>
      emit(state.copyWith(filter: filter));
}
