import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';

/// المواد بنفس التصميم: أساسية ثم اختيارية، و«أخرى» تضيفها الواجهة في آخرها.
/// قائمة واحدة لكل المراحل مؤقتاً، وتُستبدل بجدول في Supabase حسب المرحلة.
const mockSkillSubjects = [
  SkillSubjectModel(
    id: 'math',
    title: 'الرياضيات',
    group: SkillSubjectGroup.core,
    categoryTitle: 'الرياضيات',
    iconKey: 'calculate',
  ),
  SkillSubjectModel(
    id: 'physics',
    title: 'الفيزياء',
    group: SkillSubjectGroup.core,
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'chemistry',
    title: 'الكيمياء',
    group: SkillSubjectGroup.core,
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'biology',
    title: 'الأحياء',
    group: SkillSubjectGroup.core,
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'english',
    title: 'اللغة الإنجليزية',
    group: SkillSubjectGroup.core,
    categoryTitle: 'اللغات',
    iconKey: 'translate',
  ),
  SkillSubjectModel(
    id: 'arabic',
    title: 'اللغة العربية',
    group: SkillSubjectGroup.core,
    categoryTitle: 'اللغات',
    iconKey: 'study',
  ),
  SkillSubjectModel(
    id: 'computer',
    title: 'الحاسب وتقنية المعلومات',
    group: SkillSubjectGroup.core,
    categoryTitle: 'التقنية',
    iconKey: 'terminal',
  ),
  SkillSubjectModel(
    id: 'digital_design',
    title: 'التصميم الرقمي',
    group: SkillSubjectGroup.elective,
    categoryTitle: 'التصميم',
    iconKey: 'design',
  ),
  SkillSubjectModel(
    id: 'robotics',
    title: 'الروبوتات',
    group: SkillSubjectGroup.elective,
    categoryTitle: 'التقنية',
    iconKey: 'robot',
  ),
];

SkillSubjectModel _subject(String id) =>
    mockSkillSubjects.firstWhere((s) => s.id == id);

/// مهارات الحساب الوهمي الأولى بنفس التصميم. ما ليس في القائمة كتبه الطالب
/// بـ«أخرى» (بأيقونته الخاصة هنا فقط لتطابق التصميم).
List<MySkillModel> mockMySkills() => [
  const MySkillModel(
    subject: SkillSubjectModel(
      id: 'custom-python',
      title: 'برمجة Python',
      group: SkillSubjectGroup.custom,
      iconKey: 'code',
    ),
    kind: SkillKind.teach,
    level: SkillLevel.advanced,
    lessons: 'المتغيرات والشروط والحلقات وبناء مشروع صغير',
  ),
  MySkillModel(
    subject: _subject('physics'),
    kind: SkillKind.teach,
    level: SkillLevel.intermediate,
    lessons: 'قوانين نيوتن للحركة والزخم الخطي',
  ),
  const MySkillModel(
    subject: SkillSubjectModel(
      id: 'custom-public-speaking',
      title: 'مهارات الإلقاء',
      group: SkillSubjectGroup.custom,
      iconKey: 'campaign',
    ),
    kind: SkillKind.teach,
    level: SkillLevel.beginner,
  ),
  const MySkillModel(
    subject: SkillSubjectModel(
      id: 'custom-graphic-design',
      title: 'التصميم الجرافيكي',
      group: SkillSubjectGroup.custom,
      iconKey: 'palette',
    ),
    kind: SkillKind.learn,
    level: SkillLevel.beginner,
  ),
  MySkillModel(
    subject: _subject('robotics'),
    kind: SkillKind.learn,
    level: SkillLevel.beginner,
  ),
];
