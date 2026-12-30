import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import '../model/admin_subject_model.dart';
import 'admin_subjects_state.dart';

/// صفحة المواد: البحث والتصفية والإضافة والتعديل والإيقاف والحذف. كل إجراء يرجع
/// false عند الفشل لتعرض الشاشة رسالة، ثم تُعاد المواد من المستودع.
class AdminSubjectsCubit extends Cubit<AdminSubjectsState> {
  AdminSubjectsCubit(this._repository) : super(const AdminSubjectsState());

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى المواد الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final settings = await _repository.fetchSettings();
      if (!isClosed) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            subjects: settings.subjects,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void selectFilter(AdminSubjectFilter filter) =>
      emit(state.copyWith(filter: filter));

  /// المفتاح يتبدّل فوراً، ويرجع لحاله إن فشل الحفظ.
  Future<bool> setActive(AdminSubjectModel subject, bool active) async {
    if (state.isBusy) return false;
    final before = state.subjects;
    emit(
      state.copyWith(
        subjects: [
          for (final s in before)
            s.id == subject.id ? s.copyWith(isActive: active) : s,
        ],
      ),
    );
    final done = await _run(
      () => _repository.setSubjectActive(subject.id, active: active),
    );
    if (!done && !isClosed) emit(state.copyWith(subjects: before));
    return done;
  }

  Future<bool> save(AdminSubjectDraft draft) =>
      _run(() => _repository.saveSubject(draft));

  Future<AdminSubjectDeleteResult> delete(AdminSubjectModel subject) async {
    if (state.isBusy) return AdminSubjectDeleteResult.failed;
    var result = AdminSubjectDeleteResult.failed;
    final done = await _run(() async {
      try {
        await _repository.deleteSubject(subject.id);
      } on SubjectInUseException {
        result = AdminSubjectDeleteResult.inUse;
        rethrow;
      }
    });
    return done ? AdminSubjectDeleteResult.done : result;
  }

  Future<bool> _run(Future<void> Function() call) async {
    if (state.isBusy) return false;
    emit(state.copyWith(isBusy: true));
    try {
      await call();
      final settings = await _repository.fetchSettings();
      if (!isClosed) {
        emit(state.copyWith(subjects: settings.subjects, isBusy: false));
      }
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isBusy: false));
      return false;
    }
  }
}
