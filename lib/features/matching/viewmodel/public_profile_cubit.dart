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

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final profile = await _matching.fetchStudentProfile(studentId);
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, profile: profile));
      }
    } catch (_) {
      // طالب غير موجود أو خطأ اتصال: نعرض صفحة الخطأ مع إعادة المحاولة.
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }
}
