import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';

/// مهارات الطالب الحالي («مهاراتي») وقائمة المواد التي يختار منها.
abstract interface class MySkillsRepository {
  Future<List<MySkillModel>> fetchMySkills();

  Future<List<SkillSubjectModel>> fetchSubjects();

  /// يضيف مهارة جديدة، أو يستبدل بها [replacing] عند التعديل.
  Future<void> saveSkill(MySkillModel skill, {MySkillModel? replacing});

  Future<void> deleteSkill(MySkillModel skill);
}
