import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/session_model.dart';

/// تبويبا الصفحة بترتيبهما (القادمة أولاً).
enum SessionsTab { upcoming, past }

/// نتيجة آخر إلغاء، لعرض رسالة بعده.
enum SessionCancelResult { none, cancelled, failed }

class SessionsState extends Equatable {
  const SessionsState({
    this.status = LoadStatus.loading,
    this.tab = SessionsTab.upcoming,
    this.upcoming = const [],
    this.past = const [],
    this.busySessionId,
    this.cancelResult = SessionCancelResult.none,
  });

  final LoadStatus status;
  final SessionsTab tab;

  /// القادمة بالأقرب أولاً، والسابقة (المكتملة والملغاة) بالأحدث أولاً.
  final List<SessionModel> upcoming;
  final List<SessionModel> past;

  /// الجلسة التي يُرسل إلغاؤها الآن (زرها معطّل).
  final String? busySessionId;
  final SessionCancelResult cancelResult;

  List<SessionModel> get visible =>
      tab == SessionsTab.upcoming ? upcoming : past;

  SessionsState copyWith({
    LoadStatus? status,
    SessionsTab? tab,
    List<SessionModel>? upcoming,
    List<SessionModel>? past,
    String? Function()? busySessionId,
    SessionCancelResult? cancelResult,
  }) => SessionsState(
    status: status ?? this.status,
    tab: tab ?? this.tab,
    upcoming: upcoming ?? this.upcoming,
    past: past ?? this.past,
    busySessionId: busySessionId == null ? this.busySessionId : busySessionId(),
    cancelResult: cancelResult ?? this.cancelResult,
  );

  @override
  List<Object?> get props => [
    status,
    tab,
    upcoming,
    past,
    busySessionId,
    cancelResult,
  ];
}
