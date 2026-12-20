import 'package:equatable/equatable.dart';

import '../../auth/model/student_profile_model.dart';

/// مهارة رائجة: اسمها ومجالها والمراحل التي تناسبها.
class TrendingSkillModel extends Equatable {
  const TrendingSkillModel({
    required this.id,
    required this.title,
    required this.categoryTitle,
    required this.stages,
    required this.iconKey,
  });

  factory TrendingSkillModel.fromMap(Map<String, dynamic> map) =>
      TrendingSkillModel(
        id: map['id'] as String,
        title: map['title'] as String,
        categoryTitle: map['category_title'] as String,
        stages: [
          for (final name in map['stages'] as List)
            EducationStage.values.byName(name as String),
        ],
        iconKey: map['icon_key'] as String,
      );

  final String id;
  final String title;
  final String categoryTitle;
  final List<EducationStage> stages;
  final String iconKey;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'category_title': categoryTitle,
    'stages': [for (final stage in stages) stage.name],
    'icon_key': iconKey,
  };

  @override
  List<Object> get props => [id, title, categoryTitle, stages, iconKey];
}
