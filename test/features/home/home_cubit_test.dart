import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/home/viewmodel/home_cubit.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';

void main() {
  test('يحمّل خمسة مقترحين ويحدد الأول، ثم يغيّر التحديد بالضغط', () async {
    final cubit = HomeCubit(const MockMatchingRepository(delay: Duration.zero));
    await cubit.load();
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.overview!.suggestions, hasLength(5));
    expect(cubit.state.selectedSuggestionId, 'mock-1');

    cubit.selectSuggestion('mock-3');
    expect(cubit.state.selectedSuggestionId, 'mock-3');

    // إعادة التحميل تبقي التحديد ما دام الزميل في القائمة.
    await cubit.load();
    expect(cubit.state.selectedSuggestionId, 'mock-3');
    await cubit.close();
  });
}
