import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../skills/data/skills_catalog_repository.dart';
import '../data/matching_repository.dart';
import 'explore_state.dart';

/// يحمّل الطلاب المقترحين ودليل المهارات، ويدير التبويب والبحث والتحديد.
class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._matching, this._skills) : super(const ExploreState());

  final MatchingRepository _matching;
  final SkillsCatalogRepository _skills;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (overview, catalog) = await (
        _matching.fetchOverview(),
        _skills.fetchCatalog(),
      ).wait;
      if (isClosed) return;
      final students = overview.suggestions;
      final ids = students.map((s) => s.id);
      emit(
        state.copyWith(
          status: LoadStatus.success,
          students: students,
          catalog: catalog,
          // يبقى التحديد إن كان الطالب ما زال في القائمة، وإلا يُحدد الأول.
          selectedStudentId: ids.contains(state.selectedStudentId)
              ? state.selectedStudentId
              : ids.firstOrNull,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void selectTab(ExploreTab tab) => emit(state.copyWith(tab: tab));

  void search(String query) => emit(state.copyWith(query: query));

  void selectStudent(String id) => emit(state.copyWith(selectedStudentId: id));
}
