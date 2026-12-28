import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/matching_repository.dart';
import 'match_details_state.dart';

/// يحمّل تفاصيل تطابق واحد بمعرّف الطالب.
class MatchDetailsCubit extends Cubit<MatchDetailsState> {
  MatchDetailsCubit(this._matching, this.studentId)
    : super(const MatchDetailsState());

  final MatchingRepository _matching;
  final String studentId;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(const MatchDetailsState());
    try {
      final details = await _matching.fetchMatchDetails(studentId);
      if (!isClosed) {
        emit(MatchDetailsState(status: LoadStatus.success, details: details));
      }
      return true;
    } catch (_) {
      // طالب غير متاح أو خطأ اتصال: رسالة الخطأ مع إعادة المحاولة.
      if (!isClosed && !keep) {
        emit(const MatchDetailsState(status: LoadStatus.failure));
      }
      return false;
    }
  }
}
