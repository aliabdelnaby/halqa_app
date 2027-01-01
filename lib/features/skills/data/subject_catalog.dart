import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/skill_subject_model.dart';

/// قائمة المواد من جدول `subjects`، تُحمَّل مرة وتتشاركها المستودعات التي
/// تحوّل `subject_id` إلى اسم وأيقونة (مهاراتي، الحساب، التطابق، الطلبات).
/// تُعاد قراءتها عند فتح لوحة اختيار المادة فتظهر إضافات المدير.
/// الاسم بلغة التطبيق وقت الطلب: الإنجليزي إن وُجد، وإلا العربي.
class SubjectCatalog {
  /// [languageCode] يقرأ لغة التطبيق المحفوظة لحظة التحويل، فيتبعها الاسم
  /// بعد تغييرها من الإعدادات مع أول تحميل.
  SubjectCatalog(this._client, {String Function()? languageCode})
    : _languageCode = languageCode ?? (() => 'ar');

  final SupabaseClient _client;
  final String Function() _languageCode;
  Future<void>? _loading;
  var _rows = <String, Map<String, dynamic>>{};
  var _activeIds = <String>[];

  /// يحمّل القائمة أول مرة فقط؛ وعند الفشل تُعاد المحاولة في الطلب التالي.
  Future<void> load() => _loading ??= _fetch().catchError((Object e) {
    _loading = null;
    throw e;
  });

  /// المواد الفعّالة بترتيبها لقائمة الإضافة، بقراءة جديدة من الجدول.
  Future<List<SkillSubjectModel>> activeSubjects() async {
    _loading = null;
    await load();
    return [for (final id in _activeIds) _subject(_rows[id]!)];
  }

  Future<void> _fetch() async {
    final rows = await _client
        .from('subjects')
        .select(
          'id, title, title_en, category_title, category_title_en, '
          'subject_group, icon_key, is_active',
        )
        .order('sort_order', ascending: true);
    _setRows(rows);
  }

  /// صفوف جاهزة بلا اتصال، للاختبارات.
  @visibleForTesting
  void setRowsForTest(List<Map<String, dynamic>> rows) => _setRows(rows);

  void _setRows(List<Map<String, dynamic>> rows) {
    _rows = {for (final row in rows) row['id'] as String: row};
    _activeIds = [
      for (final row in rows)
        if (row['is_active'] as bool) row['id'] as String,
    ];
  }

  SkillSubjectModel _subject(Map<String, dynamic> row) {
    final english = _languageCode() == 'en';
    String text(String key) =>
        (english ? row['${key}_en'] as String? : null) ?? row[key] as String;
    return SkillSubjectModel(
      id: row['id'] as String,
      title: text('title'),
      group: SkillSubjectGroup.values.byName(row['subject_group'] as String),
      iconKey: row['icon_key'] as String,
      categoryTitle: text('category_title'),
      otherTitle: english ? row['title'] as String : row['title_en'] as String?,
    );
  }

  /// الاسم العربي لمادة من القائمة بأي لغة ظهرت بها، لما يُحفظ نصاً في
  /// الطلبات والجلسات فيراه الطرفان بالاسم نفسه. المكتوبة بـ«أخرى» كما هي.
  String storedTitle(String title) {
    for (final row in _rows.values) {
      if (row['title'] == title || row['title_en'] == title) {
        return row['title'] as String;
      }
    }
    return title;
  }

  /// مادة صف من `skills` (بعد [load]): من القائمة بمعرّفها، وإلا مكتوبة
  /// بـ«أخرى».
  SkillSubjectModel subjectOf(Map<String, dynamic> row) {
    final custom = row['custom_title'] as String?;
    // معرّف الصف للمكتوبة، لأن نصها قد لا يصلح في مسار صفحة التعديل.
    final rowId = 'custom-${row['id'] ?? custom}';
    if (custom != null) return SkillSubjectModel.custom(custom, id: rowId);
    final id = row['subject_id'] as String;
    return switch (_rows[id]) {
      final subject? => _subject(subject),
      // لم تُحمَّل القائمة أو المادة غير معروفة: تبقى بمعرّفها.
      null => SkillSubjectModel.custom(id, id: rowId),
    };
  }
}
