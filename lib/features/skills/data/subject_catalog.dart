import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/skill_subject_model.dart';

/// قائمة المواد من جدول `subjects`، تُحمَّل مرة وتتشاركها المستودعات التي
/// تحوّل `subject_id` إلى اسم وأيقونة (مهاراتي، الحساب، التطابق، الطلبات).
/// تُعاد قراءتها عند فتح لوحة اختيار المادة فتظهر إضافات المدير.
class SubjectCatalog {
  SubjectCatalog(this._client);

  final SupabaseClient _client;
  Future<void>? _loading;
  var _all = <String, SkillSubjectModel>{};
  var _active = <SkillSubjectModel>[];

  /// يحمّل القائمة أول مرة فقط؛ وعند الفشل تُعاد المحاولة في الطلب التالي.
  Future<void> load() => _loading ??= _fetch().catchError((Object e) {
    _loading = null;
    throw e;
  });

  /// المواد الفعّالة بترتيبها لقائمة الإضافة، بقراءة جديدة من الجدول.
  Future<List<SkillSubjectModel>> activeSubjects() async {
    _loading = null;
    await load();
    return _active;
  }

  Future<void> _fetch() async {
    final rows = await _client
        .from('subjects')
        .select('id, title, category_title, subject_group, icon_key, is_active')
        .order('sort_order', ascending: true);
    final all = <String, SkillSubjectModel>{};
    final active = <SkillSubjectModel>[];
    for (final row in rows) {
      final subject = SkillSubjectModel(
        id: row['id'] as String,
        title: row['title'] as String,
        group: SkillSubjectGroup.values.byName(row['subject_group'] as String),
        iconKey: row['icon_key'] as String,
        categoryTitle: row['category_title'] as String,
      );
      all[subject.id] = subject;
      if (row['is_active'] as bool) active.add(subject);
    }
    _all = all;
    _active = active;
  }

  /// مادة صف من `skills` (بعد [load]): من القائمة بمعرّفها، وإلا مكتوبة
  /// بـ«أخرى».
  SkillSubjectModel subjectOf(Map<String, dynamic> row) {
    final custom = row['custom_title'] as String?;
    // معرّف الصف للمكتوبة، لأن نصها قد لا يصلح في مسار صفحة التعديل.
    final rowId = 'custom-${row['id'] ?? custom}';
    if (custom != null) return SkillSubjectModel.custom(custom, id: rowId);
    final id = row['subject_id'] as String;
    return _all[id] ??
        // لم تُحمَّل القائمة أو المادة غير معروفة: تبقى بمعرّفها.
        SkillSubjectModel.custom(id, id: rowId);
  }
}
