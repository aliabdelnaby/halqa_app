import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/features/skills/model/skill_title.dart';

void main() {
  group('normalizeSkillTitle يوحّد صور الكتابة كما يفعل الخادم', () {
    for (final (a, b) in [
      ('الخط العربى', 'الخط العربي'),
      ('برمجة الألعاب', 'برمجة الالعاب'),
      ('إلقاء', 'القاء'),
      ('آلة', 'اله'),
      ('اللغةُ العربيّة', 'اللغه العربيه'),
      ('العـــربية', 'العربية'),
      ('  Python   Basics ', 'python basics'),
    ]) {
      test('$a = $b', () {
        expect(normalizeSkillTitle(a), normalizeSkillTitle(b));
      });
    }

    test('لا يحذف «ال» ولا يغيّر الكلمات المختلفة', () {
      expect(
        normalizeSkillTitle('الخط العربي'),
        isNot(normalizeSkillTitle('خط عربي')),
      );
    });
  });

  test('cleanSkillTitle يبقي الحروف كما كُتبت', () {
    expect(cleanSkillTitle('  الخط   العربى '), 'الخط العربى');
  });
}
