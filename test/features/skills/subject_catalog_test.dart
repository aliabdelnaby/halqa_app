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

  group('اللغة', () {
    var language = 'ar';
    final localized =
        SubjectCatalog(
          SupabaseClient('http://localhost', 'test'),
          languageCode: () => language,
        )..setRowsForTest([
          {
            'id': 'physics',
            'title': 'الفيزياء',
            'title_en': 'Physics',
            'category_title': 'العلوم',
            'category_title_en': 'Science',
            'subject_group': 'core',
            'icon_key': 'science',
            'is_active': true,
          },
          {
            'id': 'geology',
            'title': 'الجيولوجيا',
            'title_en': null,
            'category_title': 'العلوم',
            'category_title_en': null,
            'subject_group': 'elective',
            'icon_key': 'science',
            'is_active': true,
          },
        ]);
    Map<String, dynamic> row(String id) => {
      'id': 1,
      'subject_id': id,
      'custom_title': null,
    };

    test('الاسم والتصنيف يتبعان لغة التطبيق لحظة التحويل', () {
      language = 'ar';
      expect(localized.subjectOf(row('physics')).title, 'الفيزياء');
      language = 'en';
      final subject = localized.subjectOf(row('physics'));
      expect(subject.title, 'Physics');
      expect(subject.categoryTitle, 'Science');
    });

    test('بلا اسم إنجليزي تظهر بالعربي', () {
      language = 'en';
      expect(localized.subjectOf(row('geology')).title, 'الجيولوجيا');
    });

    test('الطلب يُحفظ بالاسم العربي، والمكتوبة كما هي', () {
      expect(localized.storedTitle('Physics'), 'الفيزياء');
      expect(localized.storedTitle('الفيزياء'), 'الفيزياء');
      expect(localized.storedTitle('Chess'), 'Chess');
    });
  });
}
