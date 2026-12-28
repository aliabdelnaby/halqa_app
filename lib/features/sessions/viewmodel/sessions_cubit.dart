import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/sessions_repository.dart';
import '../model/session_cancellation_model.dart';
import '../model/session_model.dart';
import 'sessions_state.dart';

/// جلساتي: تقسيم الجلسات إلى قادمة وسابقة وترتيبها، وإلغاء القادمة.
class SessionsCubit extends Cubit<SessionsState> {
  SessionsCubit(this._repository) : super(const SessionsState()) {
    // الشات والتقييم يُفتحان فوق التبويبات، فتصل نتيجتهما من هنا.
    _changes = _repository.changes.listen((_) => load());
  }

  final SessionsRepository _repository;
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
      final sessions = await _repository.fetchSessions();
      // قد يُغلق الطالب الصفحة قبل وصول البيانات.
      if (isClosed) return false;
      final upcoming = [
        for (final s in sessions)
          if (s.status == SessionStatus.upcoming) s,
      ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
      final past = [
        for (final s in sessions)
          if (s.status != SessionStatus.upcoming) s,
      ]..sort((a, b) => b.startsAt.compareTo(a.startsAt));
      emit(
        state.copyWith(
          status: LoadStatus.success,
          upcoming: upcoming,
          past: past,
        ),
      );
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(SessionsTab tab) => emit(state.copyWith(tab: tab));

  /// يلغي جلسة قادمة بسبب إجباري؛ تنتقل للسابقة بعد إعادة التحميل من
  /// [SessionsRepository.changes].
  Future<void> cancel(String sessionId, SessionCancellationModel reason) async {
    if (state.busySessionId != null || !reason.isValid) return;
    final other = reason.reason == SessionCancelReason.other;
    final trimmed = SessionCancellationModel(
      reason: reason.reason,
      note: other ? reason.note!.trim() : null,
    );
    emit(
      state.copyWith(
        busySessionId: () => sessionId,
        cancelResult: SessionCancelResult.none,
      ),
    );
    try {
      await _repository.cancelSession(sessionId, trimmed);
      if (!isClosed) {
        emit(
          state.copyWith(
            busySessionId: () => null,
            cancelResult: SessionCancelResult.cancelled,
          ),
        );
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          state.copyWith(
            busySessionId: () => null,
            cancelResult: SessionCancelResult.failed,
          ),
        );
      }
    }
  }
}
