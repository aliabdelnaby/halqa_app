import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../data/admin_repository.dart';
import '../model/admin_student_model.dart';
import 'admin_students_state.dart';

/// قائمة الطلاب عند المدير على صفحات: البحث والشريحة على الخادم، فكل تغيير
/// يبدأ القائمة من أولها، والبحث بعد توقف الكتابة قليلاً.
class AdminStudentsCubit extends Cubit<AdminStudentsState> {
  AdminStudentsCubit(this._repository, {AdminStudentFilter? filter})
    : super(AdminStudentsState(filter: filter ?? AdminStudentFilter.all));

  final AdminRepository _repository;
  Timer? _debounce;

  /// يزيد مع كل بداية جديدة، فتُهمل صفحة وصلت لبحث أو شريحة سابقين.
  int _generation = 0;

  static const searchDelay = Duration(milliseconds: 350);

  Future<PageResult<AdminStudentModel>> _fetch(int offset, int limit) =>
      _repository.fetchStudents(
        query: state.query,
        filter: state.filter,
        offset: offset,
        limit: limit,
      );

  /// [quiet] للسحب للتحديث وللرجوع من صفحة الطالب: تبقى القائمة الظاهرة بكل
  /// ما حُمِّل منها.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    final generation = ++_generation;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final limit = keep ? state.page.reloadLimit : PageResult.size;
      final (page, counts) = await (
        _fetch(0, limit),
        _repository.fetchListCounts(),
      ).wait;
      if (!isClosed && generation == _generation) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            page: PagedItems.of(page),
            total: counts.students,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep && generation == _generation) {
        emit(state.copyWith(status: LoadStatus.failure));
      }
      return false;
    }
  }

  Future<void> loadMore() async {
    final page = state.page;
    if (!page.hasMore || page.loadingMore) return;
    final generation = _generation;
    emit(state.copyWith(page: page.startedMore));
    try {
      final next = await _fetch(page.items.length, PageResult.size);
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(page: state.page.appended(next, (s) => s.id)));
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  void search(String query) {
    if (query == state.query) return;
    emit(state.copyWith(query: query));
    _debounce?.cancel();
    _debounce = Timer(searchDelay, _restart);
  }

  void selectFilter(AdminStudentFilter filter) {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter));
    _debounce?.cancel();
    _restart();
  }

  /// بحث أو شريحة جديدة: تبقى الصفحة (البحث والشرائح) ويظهر التحميل مكان
  /// الطلاب.
  Future<void> _restart() async {
    final generation = ++_generation;
    emit(state.copyWith(page: const PagedItems.loading()));
    try {
      final page = await _fetch(0, PageResult.size);
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: PagedItems.of(page)));
      }
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
