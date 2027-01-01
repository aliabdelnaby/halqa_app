import 'package:flutter_test/flutter_test.dart';

import 'package:halqa_app/features/profile/data/mock_profile_repository.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_session_room_repository.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions.dart';
import 'package:halqa_app/features/sessions/model/session_model.dart';
import 'package:halqa_app/features/sessions/model/session_rating_model.dart';
import 'package:halqa_app/features/sessions/viewmodel/session_rating_cubit.dart';
import 'package:halqa_app/features/sessions/viewmodel/session_rating_state.dart';

void main() {
  late MockExchangeStore store;
  late SessionRatingCubit rating;

  setUp(() async {
    store = MockExchangeStore();
    rating = SessionRatingCubit(
      mockLiveSessionId,
      MockSessionRoomRepository(delay: Duration.zero, store: store),
    );
    await rating.load();
  });

  tearDown(() => rating.close());

  test('الإرسال معطّل حتى تُختار نجمة', () {
    expect(rating.state.canSubmit, isFalse);
    rating.setStars(3);
    expect(rating.state.canSubmit, isTrue);
  });

  test('تغيير الفئة يُسقط الملاحظات التي لا تنتمي لها', () {
    rating.setStars(5);
    rating.toggleTag(RatingTag.patient);
    rating.toggleTag(RatingTag.other);
    rating.setStars(2);
    // «أخرى» موجودة في القائمتين فتبقى.
    expect(rating.state.tags, {RatingTag.other});
  });

  test('ملاحظة «أخرى» برقم جوال أو رابط تعطّل الإرسال', () {
    rating.setStars(2);
    rating.toggleTag(RatingTag.other);
    rating.updateNote('كلمني 0551234567');
    expect(rating.state.noteHasContact, isTrue);
    expect(rating.state.canSubmit, isFalse);
    // بلا «أخرى» لا تُرسل الملاحظة فلا تمنع.
    rating.toggleTag(RatingTag.other);
    expect(rating.state.canSubmit, isTrue);
  });

  test('التقييم يكمل الجلسة ويضيف تبادلاً و100 نقطة للحساب', () async {
    final profile = MockProfileRepository(delay: Duration.zero, store: store);
    final before = await profile.fetchCurrentAccount();

    rating.setStars(4);
    await rating.submit();

    expect(rating.state.submit, RatingSubmit.sent);
    expect(store.session(mockLiveSessionId).status, SessionStatus.completed);
    expect(store.completedExchanges, hasLength(1));
    final after = await profile.fetchCurrentAccount();
    expect(after.exchangesCount, before.exchangesCount + 1);
    expect(after.achievementPoints, before.achievementPoints + 100);
  });
}
