import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';
import 'mock_my_skills_store.dart';
import 'mock_skill_subjects.dart';
import 'my_skills_repository.dart';

/// «مهاراتي» الوهمية من المخزن المشترك مع الحساب وصفحة الطلب.
class MockMySkillsRepository implements MySkillsRepository {
  MockMySkillsRepository({
    this.delay = const Duration(milliseconds: 600),
    MockMySkillsStore? store,
  }) : _store = store ?? MockMySkillsStore();

  final Duration delay;
  final MockMySkillsStore _store;

  @override
  Future<List<MySkillModel>> fetchMySkills() async {
    await Future<void>.delayed(delay);
    return _store.skills;
  }

  @override
  Future<List<SkillSubjectModel>> fetchSubjects() async {
    await Future<void>.delayed(delay);
    return mockSkillSubjects;
  }

  @override
  Future<void> saveSkill(MySkillModel skill, {MySkillModel? replacing}) async {
    await Future<void>.delayed(delay);
    _store.save(skill, replacing: replacing);
  }

  @override
  Future<void> deleteSkill(MySkillModel skill) async {
    await Future<void>.delayed(delay);
    _store.delete(skill);
  }
}
