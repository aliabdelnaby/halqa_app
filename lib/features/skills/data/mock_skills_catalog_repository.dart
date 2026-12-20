import '../../auth/model/student_profile_model.dart';
import '../model/skill_category_model.dart';
import '../model/skills_catalog_model.dart';
import '../model/trending_skill_model.dart';
import 'skills_catalog_repository.dart';

/// دليل وهمي بنفس بيانات التصميم، حتى يُربط Supabase.
class MockSkillsCatalogRepository implements SkillsCatalogRepository {
  const MockSkillsCatalogRepository({
    this.delay = const Duration(milliseconds: 600),
  });

  final Duration delay;

  static const _catalog = SkillsCatalogModel(
    categories: [
      SkillCategoryModel(
        id: 'programming',
        title: 'البرمجة والتقنية',
        description: 'أساسيات البرمجة وبناء المشاريع الرقمية.',
        skillsCount: 18,
        iconKey: 'code',
      ),
      SkillCategoryModel(
        id: 'design',
        title: 'التصميم والإبداع',
        description: 'تصميم العروض والملصقات والواجهات.',
        skillsCount: 14,
        iconKey: 'palette',
      ),
      SkillCategoryModel(
        id: 'languages',
        title: 'اللغات',
        description: 'تطوير مهارات المحادثة والكتابة والقراءة.',
        skillsCount: 12,
        iconKey: 'translate',
      ),
      SkillCategoryModel(
        id: 'math_science',
        title: 'الرياضيات والعلوم',
        description: 'تبسيط المسائل والتجارب العلمية المدرسية.',
        skillsCount: 20,
        iconKey: 'calculate',
      ),
      SkillCategoryModel(
        id: 'arts',
        title: 'الفنون والرسم',
        description: 'الرسم اليدوي والرقمي والخط العربي.',
        skillsCount: 9,
        iconKey: 'brush',
      ),
      SkillCategoryModel(
        id: 'study',
        title: 'المهارات الدراسية',
        description: 'طرق التلخيص والخرائط الذهنية والمذاكرة.',
        skillsCount: 15,
        iconKey: 'study',
      ),
      SkillCategoryModel(
        id: 'media',
        title: 'المونتاج وصناعة المحتوى',
        description: 'تحرير الفيديو التعليمي وإنتاج العروض.',
        skillsCount: 11,
        iconKey: 'video',
      ),
      SkillCategoryModel(
        id: 'personal',
        title: 'المهارات الشخصية',
        description: 'الإلقاء والعرض الفعال والعمل الجماعي.',
        skillsCount: 10,
        iconKey: 'groups',
      ),
    ],
    trending: [
      TrendingSkillModel(
        id: 'python_basics',
        title: 'أساسيات برمجة Python',
        categoryTitle: 'البرمجة والتقنية',
        stages: [EducationStage.secondary],
        iconKey: 'terminal',
      ),
      TrendingSkillModel(
        id: 'interactive_presentations',
        title: 'تصميم العروض التفاعلية',
        categoryTitle: 'التصميم والإبداع',
        stages: [EducationStage.intermediate, EducationStage.secondary],
        iconKey: 'design',
      ),
      TrendingSkillModel(
        id: 'english_conversation',
        title: 'المحادثة باللغة الإنجليزية',
        categoryTitle: 'اللغات',
        stages: EducationStage.values,
        iconKey: 'speaking',
      ),
    ],
  );

  @override
  Future<SkillsCatalogModel> fetchCatalog() async {
    await Future<void>.delayed(delay);
    return _catalog;
  }
}
