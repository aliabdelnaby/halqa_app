import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/matching/data/mock_matching_repository.dart';
import 'package:halqa_app/features/matching/model/match_filter_model.dart';
import 'package:halqa_app/features/matching/model/match_subject.dart';
import 'package:halqa_app/features/matching/model/match_suggestion_model.dart';
import 'package:halqa_app/features/matching/viewmodel/matches_cubit.dart';
import 'package:halqa_app/features/matching/viewmodel/matches_state.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/features/skills/model/my_skill_model.dart';

void main() {
  Future<MatchesCubit> load({
    List<MatchSuggestionModel> matches =
        MockMatchingRepository.defaultSuggestions,
    bool noSkills = false,
  }) async {
    final cubit = MatchesCubit(
      MockMatchingRepository(delay: Duration.zero, suggestions: matches),
      MockMySkillsRepository(
        delay: Duration.zero,
        store: noSkills ? MockMySkillsStore(initial: const []) : null,
      ),
    );
    addTearDown(cubit.close);
    await cubit.load();
    return cubit;
  }

  test('الأعلى نسبة أولاً ومحدد، والشرائح تصفّي النوع', () async {
    final cubit = await load();
    final state = cubit.state;
    expect(state.status, LoadStatus.success);
    expect(state.visible.map((m) => m.score), [96, 92, 69, 68, 58]);
    expect(state.selectedId, 'mock-1');

    cubit.selectType(MatchTypeFilter.mutual);
    expect(cubit.state.visible.map((m) => m.username), [
      'fahad_design',
      'sultan_robot',
    ]);
    cubit.selectType(MatchTypeFilter.oneWay);
    expect(cubit.state.visible, hasLength(3));
    // عدد «الكل» لا يتأثر بالشريحة.
    expect(cubit.state.filtered, hasLength(5));
  });

  test('التصفية: الحد الأدنى والمادة والمستوى والبحث', () async {
    final cubit = await load();
    final state = cubit.state;
    expect(
      state.filteredBy(const MatchFilterModel(minScore: 69)),
      hasLength(3),
    );
    expect(
      state.filteredBy(
        const MatchFilterModel(subjects: {MatchSubject.english}),
      ),
      hasLength(1),
    );
    expect(
      state.filteredBy(const MatchFilterModel(level: SkillLevel.intermediate)),
      hasLength(2),
    );
    expect(
      state.filteredBy(const MatchFilterModel(query: 'ROBOT')).single.id,
      'mock-3',
    );

    cubit.applyFilter(const MatchFilterModel(minScore: 90));
    expect(cubit.state.filter.isActive, isTrue);
    expect(cubit.state.visible, hasLength(2));
    cubit.resetFilter();
    expect(cubit.state.filter.isActive, isFalse);
    expect(cubit.state.visible, hasLength(5));
  });

  test('الفراغ وبلا مهارات', () async {
    expect((await load(matches: const [])).state.matches, isEmpty);
    expect((await load(noSkills: true)).state.hasSkills, isFalse);
  });

  test('التطابق يُحوَّل إلى Map ويعود كما هو', () {
    for (final m in MockMatchingRepository.defaultSuggestions) {
      expect(MatchSuggestionModel.fromMap(m.toMap()), m);
    }
  });
}
