import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/matching_repository.dart';
import 'public_profile_state.dart';

/// يحمّل الملف العام لطالب واحد بمعرّفه.
class PublicProfileCubit extends Cubit<PublicProfileState> {
  PublicProfileCubit(this._matching, this.studentId)
    : super(const PublicProfileState());

  final MatchingRepository _matching;
  final String studentId;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final profile = await _matching.fetchStudentProfile(studentId);
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, profile: profile));
      }
      return true;
    } catch (_) {
      // طالب غير موجود أو خطأ اتصال: نعرض صفحة الخطأ مع إعادة المحاولة.
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }
}
