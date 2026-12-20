import 'package:equatable/equatable.dart';

import 'skill_category_model.dart';
import 'trending_skill_model.dart';

/// دليل المهارات في صفحة الاكتشاف: المجالات، والمهارات الرائجة.
class SkillsCatalogModel extends Equatable {
  const SkillsCatalogModel({required this.categories, required this.trending});

  final List<SkillCategoryModel> categories;
  final List<TrendingSkillModel> trending;

  @override
  List<Object> get props => [categories, trending];
}
