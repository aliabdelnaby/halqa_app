import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../../core/utils/paged_items.dart';
import '../data/admin_repository.dart';
import '../model/admin_skill_review_model.dart';
import 'admin_skill_reviews_state.dart';

/// «مهارات للمراجعة» عند المدير على صفحات: التحميل، والقبول، والحذف (يُشعر
/// الطالب). يعيد التحميل بهدوء مع `AdminRepository.changes`، فالحذف من صفحة
/// الطالب يُخرج المهارة من القائمة أيضاً.
class AdminSkillReviewsCubit extends Cubit<AdminSkillReviewsState> {
  AdminSkillReviewsCubit(this._repository)
    : super(const AdminSkillReviewsState()) {
    _subscription = _repository.changes.listen((_) => load(quiet: true));
  }

  final AdminRepository _repository;
  late final StreamSubscription<void> _subscription;

  /// يزيد مع كل إعادة تحميل، فتُهمل صفحة تالية طُلبت قبلها.
  int _generation = 0;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة بكل ما حُمِّل منها، وعند
  /// الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    final generation = ++_generation;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final page = await _repository.fetchSkillReviews(
        limit: keep ? state.page.reloadLimit : PageResult.size,
      );
      if (!isClosed && generation == _generation) {
        emit(
          state.copyWith(status: LoadStatus.success, page: PagedItems.of(page)),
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
      final next = await _repository.fetchSkillReviews(
        offset: page.items.length,
      );
      if (isClosed || generation != _generation) return;
      emit(state.copyWith(page: state.page.appended(next, (s) => s.id)));
    } catch (_) {
      if (!isClosed && generation == _generation) {
        emit(state.copyWith(page: state.page.failed));
      }
    }
  }

  Future<bool> approve(AdminSkillReviewModel skill) =>
      _run(skill, () => _repository.approveSkill(skill.id));

  Future<bool> delete(AdminSkillReviewModel skill) =>
      _run(skill, () => _repository.deleteSkill(skill.id));

  /// تخرج المهارة من القائمة بعد نجاح الإجراء (وتخرج من الخادم أيضاً، فتبقى
  /// الصفحة التالية في مكانها). يرجع false عند الفشل لتعرض الشاشة رسالة.
  Future<bool> _run(
    AdminSkillReviewModel skill,
    Future<void> Function() action,
  ) async {
    if (state.busyId != null) return false;
    emit(state.copyWith(busyId: () => skill.id));
    try {
      await action();
      if (!isClosed) {
        emit(
          state.copyWith(
            page: state.page.withItems([
              for (final s in state.skills)
                if (s.id != skill.id) s,
            ]),
            busyId: () => null,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(busyId: () => null));
      return false;
    }
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
