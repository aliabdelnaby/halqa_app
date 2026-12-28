import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/requests/data/mock_exchange_store.dart';
import 'package:halqa_app/features/sessions/data/mock_sessions_repository.dart';
import 'package:halqa_app/features/sessions/viewmodel/sessions_cubit.dart';
import 'package:halqa_app/features/sessions/viewmodel/sessions_state.dart';

void main() {
  test('يقسم الجلسات: القادمة بالأقرب أولاً والسابقة بالأحدث أولاً', () async {
    final cubit = SessionsCubit(
      MockSessionsRepository(
        delay: Duration.zero,
        store: MockExchangeStore(now: () => DateTime(2026, 12, 20, 15)),
      ),
    );
    addTearDown(cubit.close);
    await cubit.load();

    final state = cubit.state;
    expect(state.status, LoadStatus.success);
    // الجلسة الجارية الآن أولاً (بدأت قبل ربع ساعة).
    expect(state.upcoming.map((s) => s.id), [
      'session-live',
      'session-1',
      'session-2',
    ]);
    expect(state.upcoming[1].startsAt, DateTime(2026, 12, 23, 16));
    expect(state.past.map((s) => s.id), ['session-3', 'session-4']);
    expect(state.visible, state.upcoming);

    cubit.selectTab(SessionsTab.past);
    expect(cubit.state.visible, state.past);
  });
}
