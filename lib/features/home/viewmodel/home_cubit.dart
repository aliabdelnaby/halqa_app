import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../../matching/data/matching_repository.dart';
import 'home_state.dart';

/// يحمّل فرص التبادل والمقترحين للرئيسية، ويحفظ الزميل المحدد.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState()) {
    // الحظر وإلغاؤه يغيّران المقترحين، فنعيد التحميل.
    _changes = _repository.changes.listen((_) => load());
  }

  final MatchingRepository _repository;
  late final StreamSubscription<void> _changes;

  @override
  Future<void> close() {
    _changes.cancel();
    return super.close();
  }

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) {
      emit(
        HomeState(
          overview: state.overview,
          selectedSuggestionId: state.selectedSuggestionId,
        ),
      );
    }
    try {
      final overview = await _repository.fetchOverview();
      if (isClosed) return false;
      final ids = overview.suggestions.map((s) => s.id);
      // يبقى التحديد السابق إن كان ما زال في القائمة، وإلا يُحدد الأول.
      final selected = ids.contains(state.selectedSuggestionId)
          ? state.selectedSuggestionId
          : ids.firstOrNull;
      emit(
        HomeState(
          status: LoadStatus.success,
          overview: overview,
          selectedSuggestionId: selected,
        ),
      );
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(const HomeState(status: LoadStatus.failure));
      return false;
    }
  }

  void selectSuggestion(String id) {
    if (id == state.selectedSuggestionId) return;
    emit(
      HomeState(
        status: state.status,
        overview: state.overview,
        selectedSuggestionId: id,
      ),
    );
  }
}
