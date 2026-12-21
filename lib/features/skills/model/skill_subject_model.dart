import 'package:equatable/equatable.dart';

/// مادة أو مهارة يمكن إضافتها لـ«مهاراتي»، مع تصنيفها وأيقونتها.
class SkillSubjectModel extends Equatable {
  const SkillSubjectModel({
    required this.id,
    required this.title,
    required this.categoryTitle,
    required this.iconKey,
  });

  factory SkillSubjectModel.fromMap(Map<String, dynamic> map) =>
      SkillSubjectModel(
        id: map['id'] as String,
        title: map['title'] as String,
        categoryTitle: map['category_title'] as String,
        iconKey: map['icon_key'] as String,
      );

  final String id;
  final String title;
  final String categoryTitle;

  /// مفتاح نصي للأيقونة تحوّله الواجهة بـ skillIconData.
  final String iconKey;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'category_title': categoryTitle,
    'icon_key': iconKey,
  };

  @override
  List<Object> get props => [id, title, categoryTitle, iconKey];
}
