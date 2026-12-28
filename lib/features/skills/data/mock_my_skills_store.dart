import 'dart:async';

import '../model/my_skill_model.dart';
import '../model/skill_title.dart';
import 'mock_skill_subjects.dart';

/// مهارات الطالب في الذاكرة، يتشاركها «مهاراتي» والحساب وصفحة الطلب، فتظهر
/// الإضافة والتعديل في كل مكان حتى يُغلق التطبيق. يُستبدل بـ Supabase.
class MockMySkillsStore {
  /// يبدأ بمهارات التصميم، أو بـ [initial] (مثل قائمة فارغة في الاختبار).
  MockMySkillsStore({List<MySkillModel>? initial})
    : _skills = [...initial ?? mockMySkills()];

  final List<MySkillModel> _skills;
  final _changes = StreamController<void>.broadcast();

  /// يُطلق بعد كل إضافة أو تعديل أو حذف، فيتحدث الحساب أينما فُتح النموذج.
  Stream<void> get changes => _changes.stream;

  List<MySkillModel> get skills => List.unmodifiable(_skills);

  List<String> titlesOf(SkillKind kind) => [
    for (final s in _skills)
      if (s.kind == kind) s.subject.title,
  ];

  /// يضيف [skill]، أو يستبدل به [replacing] في مكانه عند التعديل.
  /// المادة (أو الاسم المكتوب بـ«أخرى») لا تتكرر في القائمتين معاً، فتُرمى
  /// حالة خطأ إن سبق إضافتها.
  void save(MySkillModel skill, {MySkillModel? replacing}) {
    final title = normalizeSkillTitle(skill.subject.title);
    final taken = _skills.any(
      (s) =>
          s != replacing &&
          (s.subject.id == skill.subject.id ||
              normalizeSkillTitle(s.subject.title) == title),
    );
    if (taken) throw StateError('Subject ${skill.subject.id} already added');
    final index = replacing == null ? -1 : _skills.indexOf(replacing);
    if (index < 0) {
      _skills.add(skill);
    } else {
      _skills[index] = skill;
    }
    _changes.add(null);
  }

  void delete(MySkillModel skill) {
    if (!_skills.remove(skill)) throw StateError('Skill not found');
    _changes.add(null);
  }
}
