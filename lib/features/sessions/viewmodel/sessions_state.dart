import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/session_model.dart';

/// تبويبا الصفحة بترتيبهما (القادمة أولاً).
enum SessionsTab { upcoming, past }

class SessionsState extends Equatable {
  const SessionsState({
    this.status = LoadStatus.loading,
    this.tab = SessionsTab.upcoming,
    this.upcoming = const [],
    this.past = const [],
  });

  final LoadStatus status;
  final SessionsTab tab;

  /// القادمة بالأقرب أولاً، والسابقة بالأحدث أولاً.
  final List<SessionModel> upcoming;
  final List<SessionModel> past;

  List<SessionModel> get visible =>
      tab == SessionsTab.upcoming ? upcoming : past;

  SessionsState copyWith({
    LoadStatus? status,
    SessionsTab? tab,
    List<SessionModel>? upcoming,
    List<SessionModel>? past,
  }) => SessionsState(
    status: status ?? this.status,
    tab: tab ?? this.tab,
    upcoming: upcoming ?? this.upcoming,
    past: past ?? this.past,
  );

  @override
  List<Object?> get props => [status, tab, upcoming, past];
}
