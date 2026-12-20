import '../model/skills_catalog_model.dart';

/// دليل مجالات المهارات والمهارات الرائجة.
abstract interface class SkillsCatalogRepository {
  Future<SkillsCatalogModel> fetchCatalog();
}
