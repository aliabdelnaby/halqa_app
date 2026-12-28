import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/achievements_repository.dart';
import 'achievements_state.dart';

/// إنجازاتي وصفحة الأوسمة وسجل النقاط، وتعديل الهدف الشهري.
class AchievementsCubit extends Cubit<AchievementsState> {
  AchievementsCubit(this._repository) : super(const AchievementsState()) {
    // التبويب يبقى في الذاكرة، فيتحدث بعد اكتمال تبادل من الشات.
    _changes = _repository.changes.listen((_) => load());
  }

  final AchievementsRepository _repository;
  late final StreamSubscription<void> _changes;

  @override
  Future<void> close() async {
    await _changes.cancel();
    return super.close();
  }

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final achievements = await _repository.fetchAchievements();
      if (!isClosed) {
        emit(
          state.copyWith(
            status: LoadStatus.success,
            achievements: achievements,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  /// null يزيل الهدف. يرجع true إن حُفظ، لتعرض الشاشة رسالته.
  Future<bool> setMonthlyGoal(int? goal) async {
    final current = state.achievements;
    if (current == null || state.isSavingGoal) return false;
    emit(state.copyWith(isSavingGoal: true));
    try {
      await _repository.updateMonthlyGoal(goal);
      if (!isClosed) {
        emit(
          state.copyWith(
            achievements: current.copyWith(monthlyGoal: () => goal),
            isSavingGoal: false,
          ),
        );
      }
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isSavingGoal: false));
      return false;
    }
  }
}
