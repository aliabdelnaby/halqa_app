import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../auth/model/student_profile_model.dart';
import '../data/admin_repository.dart';
import 'admin_student_state.dart';

/// صفحة «بيانات الطالب»: التحميل، والإيقاف أو إلغاؤه، وتعديل المرحلة والصف،
/// وحذف مهارة مكتوبة أو نبذة لا تليق.
/// بعد كل إجراء تُعاد البيانات من المستودع.
class AdminStudentCubit extends Cubit<AdminStudentState> {
  AdminStudentCubit(this._repository, this.studentId)
    : super(const AdminStudentState());

  final AdminRepository _repository;
  final String studentId;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final details = await _repository.fetchStudent(studentId);
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, details: details));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  /// يرجع false عند الفشل لتعرض الشاشة رسالة.
  Future<bool> toggleSuspension() {
    final suspend = !(state.details?.student.suspended ?? false);
    return _run(() => _repository.setSuspended(studentId, suspended: suspend));
  }

  Future<bool> setGrade(EducationStage stage, int grade) =>
      _run(() => _repository.setGrade(studentId, stage: stage, grade: grade));

  /// مهارة مكتوبة بـ«أخرى» لا تليق.
  Future<bool> deleteSkill(String skillId) =>
      _run(() => _repository.deleteSkill(skillId));

  /// نبذة لا تليق.
  Future<bool> clearBio() => _run(() => _repository.clearBio(studentId));

  Future<bool> _run(Future<void> Function() call) async {
    if (state.isBusy || state.details == null) return false;
    emit(state.copyWith(isBusy: true));
    try {
      await call();
      final details = await _repository.fetchStudent(studentId);
      if (!isClosed) emit(state.copyWith(details: details, isBusy: false));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isBusy: false));
      return false;
    }
  }
}
