import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';

/// مواد المناهج السعودية ومهارات عامة، مصنّفة. تُستبدل بجدول في Supabase.
const mockSkillSubjects = [
  SkillSubjectModel(
    id: 'python',
    title: 'برمجة Python',
    categoryTitle: 'البرمجة',
    iconKey: 'code',
  ),
  SkillSubjectModel(
    id: 'web',
    title: 'تصميم المواقع',
    categoryTitle: 'البرمجة',
    iconKey: 'terminal',
  ),
  SkillSubjectModel(
    id: 'robotics',
    title: 'برمجة الروبوتات',
    categoryTitle: 'الروبوتات',
    iconKey: 'robot',
  ),
  SkillSubjectModel(
    id: 'math',
    title: 'الرياضيات',
    categoryTitle: 'الرياضيات',
    iconKey: 'calculate',
  ),
  SkillSubjectModel(
    id: 'physics',
    title: 'الفيزياء',
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'chemistry',
    title: 'الكيمياء',
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'biology',
    title: 'الأحياء',
    categoryTitle: 'العلوم',
    iconKey: 'science',
  ),
  SkillSubjectModel(
    id: 'arabic',
    title: 'اللغة العربية',
    categoryTitle: 'اللغات',
    iconKey: 'study',
  ),
  SkillSubjectModel(
    id: 'english',
    title: 'اللغة الإنجليزية',
    categoryTitle: 'اللغات',
    iconKey: 'translate',
  ),
  SkillSubjectModel(
    id: 'english_conversation',
    title: 'المحادثة الإنجليزية',
    categoryTitle: 'اللغات',
    iconKey: 'speaking',
  ),
  SkillSubjectModel(
    id: 'graphic_design',
    title: 'التصميم الجرافيكي',
    categoryTitle: 'التصميم',
    iconKey: 'palette',
  ),
  SkillSubjectModel(
    id: 'digital_design',
    title: 'التصميم الرقمي',
    categoryTitle: 'التصميم',
    iconKey: 'design',
  ),
  SkillSubjectModel(
    id: 'calligraphy',
    title: 'الخط العربي',
    categoryTitle: 'الفنون',
    iconKey: 'draw',
  ),
  SkillSubjectModel(
    id: 'video_editing',
    title: 'المونتاج',
    categoryTitle: 'صناعة المحتوى',
    iconKey: 'video',
  ),
  SkillSubjectModel(
    id: 'public_speaking',
    title: 'مهارات الإلقاء',
    categoryTitle: 'العرض والإلقاء',
    iconKey: 'campaign',
  ),
  SkillSubjectModel(
    id: 'study_skills',
    title: 'مهارات المذاكرة',
    categoryTitle: 'المهارات الدراسية',
    iconKey: 'study',
  ),
];

SkillSubjectModel _subject(String id) =>
    mockSkillSubjects.firstWhere((s) => s.id == id);

/// مهارات الحساب الوهمي الأولى بنفس التصميم.
List<MySkillModel> mockMySkills() => [
  MySkillModel(
    subject: _subject('python'),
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
  MySkillModel(
    subject: _subject('public_speaking'),
    kind: SkillKind.teach,
    level: SkillLevel.beginner,
  ),
  MySkillModel(
    subject: _subject('graphic_design'),
    kind: SkillKind.learn,
    level: SkillLevel.beginner,
  ),
  MySkillModel(
    subject: _subject('robotics'),
    kind: SkillKind.learn,
    level: SkillLevel.beginner,
  ),
];
