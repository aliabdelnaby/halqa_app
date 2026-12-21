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

  Future<void> load() async {
    emit(const MatchDetailsState());
    try {
      final details = await _matching.fetchMatchDetails(studentId);
      if (!isClosed) {
        emit(MatchDetailsState(status: LoadStatus.success, details: details));
      }
    } catch (_) {
      // طالب غير متاح أو خطأ اتصال: رسالة الخطأ مع إعادة المحاولة.
      if (!isClosed) {
        emit(const MatchDetailsState(status: LoadStatus.failure));
      }
    }
  }
}
