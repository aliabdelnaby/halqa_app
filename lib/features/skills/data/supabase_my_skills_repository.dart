import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';
import 'mock_skill_subjects.dart';
import 'my_skills_repository.dart';

/// «مهاراتي» من جدول `skills`. المادة من القائمة تُحفظ بمعرّفها
/// (`subject_id`)، والمكتوبة بـ«أخرى» بنصها (`custom_title`). الصف يُعرف بنوعه
/// ومادته معاً (فريدان لكل طالب في القاعدة)، فلا يحتاج النموذج معرّفاً.
class SupabaseMySkillsRepository implements MySkillsRepository {
  SupabaseMySkillsRepository(this._client);

  final SupabaseClient _client;
  final _changes = StreamController<void>.broadcast();

  /// يُطلق بعد كل إضافة أو تعديل أو حذف، فيعيد الحساب التحميل أينما فُتح
  /// النموذج (مثل إكمال الملف).
  Stream<void> get changes => _changes.stream;

  String get _userId => _client.auth.currentUser!.id;

  // TODO(supabase): قائمة المواد ثابتة في التطبيق حتى تُنقل لجدول يديره المدير.
  @override
  Future<List<SkillSubjectModel>> fetchSubjects() async => mockSkillSubjects;

  /// مادة الصف: من القائمة بمعرّفها، وإلا مكتوبة بـ«أخرى».
  static SkillSubjectModel subjectOf(Map<String, dynamic> row) {
    final custom = row['custom_title'] as String?;
    // معرّف الصف للمكتوبة، لأن نصها قد لا يصلح في مسار صفحة التعديل.
    final rowId = 'custom-${row['id'] ?? custom}';
    if (custom != null) return SkillSubjectModel.custom(custom, id: rowId);
    final id = row['subject_id'] as String;
    return mockSkillSubjects.where((s) => s.id == id).firstOrNull ??
        // مادة أُزيلت من القائمة بعد إضافتها: تبقى باسمها.
        SkillSubjectModel.custom(id, id: rowId);
  }

  @override
  Future<List<MySkillModel>> fetchMySkills() async {
    final rows = await _client
        .from('skills')
        .select('id, kind, subject_id, custom_title, level, lessons')
        .eq('owner_id', _userId)
        .order('created_at', ascending: true);
    return [
      for (final row in rows)
        MySkillModel(
          subject: subjectOf(row),
          kind: SkillKind.values.byName(row['kind'] as String),
          level: SkillLevel.values.byName(row['level'] as String),
          lessons: row['lessons'] as String?,
        ),
    ];
  }

  Map<String, dynamic> _row(MySkillModel skill) {
    final isCustom = skill.subject.group == SkillSubjectGroup.custom;
    return {
      'kind': skill.kind.name,
      'subject_id': isCustom ? null : skill.subject.id,
      'custom_title': isCustom ? skill.subject.title.trim() : null,
      'level': skill.level.name,
      'lessons': skill.lessons,
    };
  }

  /// يحدد صف [skill] بنوعه ومادته.
  PostgrestFilterBuilder<T> _match<T>(
    PostgrestFilterBuilder<T> query,
    MySkillModel skill,
  ) {
    final row = _row(skill);
    final filtered = query
        .eq('owner_id', _userId)
        .eq('kind', row['kind'] as String);
    final custom = row['custom_title'] as String?;
    return custom != null
        ? filtered.eq('custom_title', custom)
        : filtered.eq('subject_id', row['subject_id'] as String);
  }

  @override
  Future<void> saveSkill(MySkillModel skill, {MySkillModel? replacing}) async {
    final row = _row(skill);
    if (replacing == null) {
      await _client.from('skills').insert({...row, 'owner_id': _userId});
    } else {
      await _match(_client.from('skills').update(row), replacing);
    }
    _changes.add(null);
  }

  @override
  Future<void> deleteSkill(MySkillModel skill) async {
    await _match(_client.from('skills').delete(), skill);
    _changes.add(null);
  }
}
