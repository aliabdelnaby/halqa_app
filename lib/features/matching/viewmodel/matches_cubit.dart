import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../skills/data/my_skills_repository.dart';
import '../data/matching_repository.dart';
import '../model/match_filter_model.dart';
import 'matches_state.dart';

/// يحمّل التطابقات ومهارات الطالب، ويدير شريحة النوع والتصفية والتحديد.
class MatchesCubit extends Cubit<MatchesState> {
  MatchesCubit(this._matching, this._skills) : super(const MatchesState()) {
    // الحظر وإلغاؤه يغيّران القائمة، فنعيد التحميل.
    _changes = _matching.changes.listen((_) => load());
  }

  final MatchingRepository _matching;
  final MySkillsRepository _skills;
  late final StreamSubscription<void> _changes;

  @override
  Future<void> close() {
    _changes.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (overview, skills) = await (
        _matching.fetchOverview(),
        _skills.fetchMySkills(),
      ).wait;
      if (isClosed) return;
      // الأعلى نسبة أولاً.
      final matches = [...overview.suggestions]
        ..sort((a, b) => b.score.compareTo(a.score));
      final ids = matches.map((m) => m.id);
      emit(
        state.copyWith(
          status: LoadStatus.success,
          hasSkills: skills.isNotEmpty,
          matches: matches,
          // يبقى التحديد إن كان الطالب ما زال في القائمة، وإلا الأعلى نسبة.
          selectedId: ids.contains(state.selectedId)
              ? state.selectedId
              : ids.firstOrNull,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void selectType(MatchTypeFilter type) => emit(state.copyWith(type: type));

  void applyFilter(MatchFilterModel filter) =>
      emit(state.copyWith(filter: filter));

  void resetFilter() => emit(state.copyWith(filter: const MatchFilterModel()));

  void select(String id) => emit(state.copyWith(selectedId: id));
}
