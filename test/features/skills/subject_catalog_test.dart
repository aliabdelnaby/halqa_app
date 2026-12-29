import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:halqa_app/features/skills/data/subject_catalog.dart';
import 'package:halqa_app/features/skills/model/skill_subject_model.dart';

void main() {
  // لا اتصال: نختبر تحويل الصف قبل التحميل فقط.
  final catalog = SubjectCatalog(SupabaseClient('http://localhost', 'test'));

  test('المهارة المكتوبة بـ«أخرى» بنصها ومعرّف صفها', () {
    final subject = catalog.subjectOf({
      'id': 7,
      'subject_id': null,
      'custom_title': 'الشطرنج',
    });
    expect(subject.title, 'الشطرنج');
    expect(subject.id, 'custom-7');
    expect(subject.group, SkillSubjectGroup.custom);
  });

  test('مادة غير معروفة تبقى بمعرّفها بدل أن تفشل', () {
    final subject = catalog.subjectOf({
      'id': 9,
      'subject_id': 'geology',
      'custom_title': null,
    });
    expect(subject.title, 'geology');
    expect(subject.isCustom, isTrue);
  });
}
