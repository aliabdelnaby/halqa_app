import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import '../model/admin_skill_review_model.dart';
import 'admin_skill_reviews_state.dart';

/// «مهارات للمراجعة» عند المدير: التحميل، والقبول، والحذف (يُشعر الطالب).
/// يعيد التحميل بهدوء مع `AdminRepository.changes`، فالحذف من صفحة الطالب
/// يُخرج المهارة من القائمة أيضاً.
class AdminSkillReviewsCubit extends Cubit<AdminSkillReviewsState> {
  AdminSkillReviewsCubit(this._repository)
    : super(const AdminSkillReviewsState()) {
    _subscription = _repository.changes.listen((_) => load(quiet: true));
  }

  final AdminRepository _repository;
  late final StreamSubscription<void> _subscription;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final skills = await _repository.fetchSkillReviews();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, skills: skills));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  Future<bool> approve(AdminSkillReviewModel skill) =>
      _run(skill, () => _repository.approveSkill(skill.id));

  Future<bool> delete(AdminSkillReviewModel skill) =>
      _run(skill, () => _repository.deleteSkill(skill.id));

  /// تخرج المهارة من القائمة بعد نجاح الإجراء. يرجع false عند الفشل لتعرض
  /// الشاشة رسالة.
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
            skills: [
              for (final s in state.skills)
                if (s.id != skill.id) s,
            ],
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
