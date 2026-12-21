import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/moderation_repository.dart';
import '../model/blocked_student_model.dart';
import 'blocked_students_state.dart';

/// قائمة المحظورين في الإعدادات، وإلغاء الحظر منها.
class BlockedStudentsCubit extends Cubit<BlockedStudentsState> {
  BlockedStudentsCubit(this._moderation) : super(const BlockedStudentsState());

  final ModerationRepository _moderation;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final students = await _moderation.fetchBlocked();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, students: students));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  /// يرجع true إن أُلغي الحظر، لتعرض الشاشة رسالته.
  Future<bool> unblock(BlockedStudentModel student) async {
    if (state.unblockingId != null) return false;
    emit(state.copyWith(unblockingId: () => student.id));
    try {
      await _moderation.unblockStudent(student.id);
      if (isClosed) return true;
      emit(
        state.copyWith(
          students: [
            for (final s in state.students)
              if (s.id != student.id) s,
          ],
          unblockingId: () => null,
        ),
      );
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(unblockingId: () => null));
      return false;
    }
  }
}
