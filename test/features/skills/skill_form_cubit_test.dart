import 'package:flutter_test/flutter_test.dart';
import 'package:halqa_app/core/utils/load_status.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_repository.dart';
import 'package:halqa_app/features/skills/data/mock_my_skills_store.dart';
import 'package:halqa_app/features/skills/data/mock_skill_subjects.dart';
import 'package:halqa_app/features/skills/model/my_skill_model.dart';
import 'package:halqa_app/features/skills/viewmodel/my_skills_cubit.dart';
import 'package:halqa_app/features/skills/viewmodel/skill_form_cubit.dart';
import 'package:halqa_app/features/skills/viewmodel/skill_form_state.dart';

void main() {
  late MockMySkillsStore store;
  late MockMySkillsRepository repository;

  setUp(() {
    store = MockMySkillsStore();
    repository = MockMySkillsRepository(delay: Duration.zero, store: store);
  });

  Future<SkillFormCubit> form({
    SkillKind kind = SkillKind.teach,
    String? edit,
  }) async {
    final cubit = SkillFormCubit(
      repository,
      initialKind: kind,
      editSubjectId: edit,
    );
    addTearDown(cubit.close);
    await cubit.load();
    return cubit;
  }

  test('مهاراتي: تبويبان بعدّاد، والتعليم أولاً', () async {
    final cubit = MySkillsCubit(repository);
    addTearDown(cubit.close);
    await cubit.load();
    expect(cubit.state.status, LoadStatus.success);
    expect(cubit.state.visible.map((s) => s.subject.title), [
      'برمجة Python',
      'الفيزياء',
      'مهارات الإلقاء',
    ]);
    cubit.selectTab(SkillKind.learn);
    expect(cubit.state.visible, hasLength(2));
  });

  test('الإضافة تخفي المواد المضافة، وتحتاج مادة ومستوى', () async {
    final cubit = await form();
    // من القائمة أُضيفت الفيزياء والروبوتات فقط، والبقية مكتوبة بـ«أخرى».
    expect(cubit.state.subjects, hasLength(mockSkillSubjects.length - 2));
    expect(cubit.state.subjects.map((s) => s.id), isNot(contains('physics')));
    expect(cubit.state.canSave, isFalse);

    cubit.selectSubject('chemistry');
    expect(cubit.state.canSave, isFalse);
    cubit
      ..selectLevel(SkillLevel.intermediate)
      ..updateLessons('  الروابط الكيميائية  ');
    await cubit.save();

    expect(cubit.state.result, SkillFormResult.added);
    final added = store.skills.last;
    expect(added.subject.id, 'chemistry');
    expect(added.level, SkillLevel.intermediate);
    expect(added.lessons, 'الروابط الكيميائية');
    expect(store.titlesOf(SkillKind.teach), contains('الكيمياء'));
  });

  test('مهارة التعلم مبتدئ دائماً ولا تحتاج اختيار مستوى', () async {
    final cubit = await form(kind: SkillKind.learn);
    cubit
      ..selectLevel(SkillLevel.advanced)
      ..selectSubject('math');
    expect(cubit.state.canSave, isTrue);
    await cubit.save();
    final added = store.skills.last;
    expect(added.kind, SkillKind.learn);
    expect(added.level, SkillLevel.beginner);
    expect(added.lessons, isNull);
  });

  test('التعديل يعبّئ القيم، ونقلها للتعلم يبقيها في مكانها', () async {
    final cubit = await form(edit: 'physics');
    expect(cubit.state.isEditing, isTrue);
    expect(cubit.state.level, SkillLevel.intermediate);
    expect(cubit.state.lessons, 'قوانين نيوتن للحركة والزخم الخطي');
    // مادة المهارة نفسها متاحة في القائمة.
    expect(cubit.state.subjects.map((s) => s.id), contains('physics'));

    cubit.selectKind(SkillKind.learn);
    await cubit.save();
    expect(cubit.state.result, SkillFormResult.updated);
    expect(store.skills, hasLength(5));
    expect(store.skills[1].kind, SkillKind.learn);
    expect(store.skills[1].level, SkillLevel.beginner);
  });

  test('الحذف يزيل المهارة', () async {
    final cubit = await form(edit: 'robotics');
    await cubit.delete();
    expect(cubit.state.result, SkillFormResult.deleted);
    expect(store.titlesOf(SkillKind.learn), ['التصميم الجرافيكي']);
  });

  test('«أخرى» تحتاج اسماً غير مكرر، وتُحفظ مهارة مكتوبة', () async {
    final cubit = await form();
    cubit
      ..selectSubject('chemistry')
      ..selectLevel(SkillLevel.advanced)
      ..selectOther();
    expect(cubit.state.subject, isNull);
    expect(cubit.state.canSave, isFalse);

    // الاسم المضاف لا يتكرر مهما اختلفت المسافات وحالة الحروف.
    cubit.updateCustomTitle('  برمجة   PYTHON ');
    expect(cubit.state.isCustomTitleTaken, isTrue);
    expect(cubit.state.canSave, isFalse);

    cubit.updateCustomTitle('  الخط   العربي ');
    expect(cubit.state.canSave, isTrue);
    await cubit.save();
    final added = store.skills.last;
    expect(added.subject.isCustom, isTrue);
    expect(added.subject.title, 'الخط العربي');
    expect(added.subject.categoryTitle, isNull);
  });

  test('«أخرى» باسم مادة في القائمة تقترح اختيارها ولا تُحفظ مكتوبة', () async {
    final cubit = await form();
    cubit
      ..selectLevel(SkillLevel.advanced)
      ..selectOther()
      // بتشكيل ومسافات زائدة، فالمقارنة بعد توحيد الكتابة.
      ..updateCustomTitle('  الكِيمياء ');
    expect(cubit.state.existingSubject?.id, 'chemistry');
    expect(cubit.state.canSave, isFalse);

    cubit.selectSubject(cubit.state.existingSubject!.id);
    expect(cubit.state.isOther, isFalse);
    expect(cubit.state.subject?.id, 'chemistry');
    expect(cubit.state.canSave, isTrue);
  });

  test('رقم أو رابط في اسم المهارة أو دروسها يمنع الحفظ', () async {
    final cubit = await form();
    cubit
      ..selectLevel(SkillLevel.advanced)
      ..selectOther()
      ..updateCustomTitle('www.example.com');
    expect(cubit.state.customTitleHasContact, isTrue);
    expect(cubit.state.canSave, isFalse);

    cubit
      ..updateCustomTitle('الخط العربي')
      ..updateLessons('تواصل معي 0551234567');
    expect(cubit.state.lessonsHasContact, isTrue);
    expect(cubit.state.canSave, isFalse);

    cubit.updateLessons('خط الرقعة والنسخ');
    expect(cubit.state.canSave, isTrue);
  });

  test('تعديل مهارة مكتوبة يعبّئ اسمها ويحتفظ بمعرّفها', () async {
    final cubit = await form(edit: 'custom-python');
    expect(cubit.state.isOther, isTrue);
    expect(cubit.state.customTitle, 'برمجة Python');
    // اسمها نفسه ليس مكرراً عند تعديلها.
    expect(cubit.state.canSave, isTrue);

    cubit.updateCustomTitle('Python للمبتدئين');
    await cubit.save();
    expect(store.skills.first.subject.id, 'custom-python');
    expect(store.skills.first.subject.title, 'Python للمبتدئين');

    // والعودة لمادة من القائمة تستبدلها بها.
    final again = await form(edit: 'custom-python');
    again.selectSubject('math');
    await again.save();
    expect(store.skills.first.subject.id, 'math');
  });

  test('مادة مضافة لا تُضاف مرة ثانية، ومعرّف غير موجود يعرض الخطأ', () async {
    final skill = store.skills.first;
    expect(
      () => store.save(
        MySkillModel(
          subject: skill.subject,
          kind: SkillKind.learn,
          level: SkillLevel.beginner,
        ),
      ),
      throwsStateError,
    );
    final missing = await form(edit: 'missing');
    expect(missing.state.status, LoadStatus.failure);
  });
}
