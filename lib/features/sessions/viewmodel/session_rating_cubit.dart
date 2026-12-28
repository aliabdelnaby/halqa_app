import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/session_room_repository.dart';
import 'session_rating_state.dart';
import '../model/session_rating_model.dart';

/// تقييم الجلسة: النجوم، والملاحظات الجاهزة، و«أخرى» بنص.
class SessionRatingCubit extends Cubit<SessionRatingState> {
  SessionRatingCubit(this.sessionId, this._repository)
    : super(const SessionRatingState());

  final String sessionId;
  final SessionRoomRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final session = await _repository.fetchSession(sessionId);
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, session: session));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  /// تغيير الفئة (أعجبني / يمكن تحسينه) يُسقط ما لا ينتمي لها.
  void setStars(int stars) {
    final allowed = RatingTag.forStars(stars);
    emit(
      state.copyWith(
        stars: stars,
        tags: state.tags.where(allowed.contains).toSet(),
      ),
    );
  }

  void toggleTag(RatingTag tag) {
    final tags = Set.of(state.tags);
    if (!tags.remove(tag)) tags.add(tag);
    emit(state.copyWith(tags: tags));
  }

  void updateNote(String note) => emit(state.copyWith(note: note));

  Future<void> submit() async {
    if (!state.canSubmit) return;
    emit(state.copyWith(submit: RatingSubmit.sending));
    final other = state.tags.contains(RatingTag.other);
    try {
      await _repository.rateSession(
        sessionId,
        SessionRatingModel(
          stars: state.stars,
          tags: state.tags,
          note: other ? state.note.trim() : '',
        ),
      );
      if (!isClosed) emit(state.copyWith(submit: RatingSubmit.sent));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(submit: RatingSubmit.failure));
    }
  }
}
