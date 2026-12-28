import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/session_model.dart';
import '../model/session_rating_model.dart';

/// إرسال التقييم: قبل، أثناء، بعد النجاح، أو بعد الفشل.
enum RatingSubmit { idle, sending, sent, failure }

class SessionRatingState extends Equatable {
  const SessionRatingState({
    this.status = LoadStatus.loading,
    this.session,
    this.stars = 0,
    this.tags = const {},
    this.note = '',
    this.submit = RatingSubmit.idle,
  });

  final LoadStatus status;
  final SessionModel? session;
  final int stars;
  final Set<RatingTag> tags;
  final String note;
  final RatingSubmit submit;

  /// الإرسال يحتاج نجمة واحدة على الأقل.
  bool get canSubmit => stars > 0 && submit != RatingSubmit.sending;

  SessionRatingState copyWith({
    LoadStatus? status,
    SessionModel? session,
    int? stars,
    Set<RatingTag>? tags,
    String? note,
    RatingSubmit? submit,
  }) => SessionRatingState(
    status: status ?? this.status,
    session: session ?? this.session,
    stars: stars ?? this.stars,
    tags: tags ?? this.tags,
    note: note ?? this.note,
    submit: submit ?? this.submit,
  );

  @override
  List<Object?> get props => [status, session, stars, tags, note, submit];
}
