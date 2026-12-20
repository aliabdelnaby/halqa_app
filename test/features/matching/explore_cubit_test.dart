import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/viewmodel/explore_cubit.dart';
import 'package:halqa_app/features/matching/viewmodel/explore_state.dart';
import 'package:halqa_app/features/skills/data/mock_skills_catalog_repository.dart';

void main() {
  late ExploreCubit cubit;

  setUp(() async {
    cubit = ExploreCubit(
      const MockMatchingRepository(delay: Duration.zero),
      const MockSkillsCatalogRepository(delay: Duration.zero),
    );
    await cubit.load();
  });

  tearDown(() => cubit.close());

  test('يبدأ بتبويب الطلاب ويحدد أول طالب', () {
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.tab, ExploreTab.students);
    expect(cubit.state.visibleStudents, hasLength(5));
    expect(cubit.state.selectedStudentId, 'mock-1');
    expect(cubit.state.visibleCategories, hasLength(8));
    expect(cubit.state.visibleTrending, hasLength(3));
  });

  test('البحث يصفّي بالاسم والمهارات، ويتجاهل حالة الأحرف', () {
    cubit.search('python');
    expect(cubit.state.visibleStudents.map((s) => s.displayName), [
      'فهد العتيبي',
    ]);
    expect(cubit.state.visibleTrending.map((t) => t.title), [
      'أساسيات برمجة Python',
    ]);
    cubit.search('  ');
    expect(cubit.state.visibleStudents, hasLength(5));
  });

  test('تغيير التبويب والتحديد', () {
    cubit
      ..selectTab(ExploreTab.skills)
      ..selectStudent('mock-4');
    expect(cubit.state.tab, ExploreTab.skills);
    expect(cubit.state.selectedStudentId, 'mock-4');
  });
}
