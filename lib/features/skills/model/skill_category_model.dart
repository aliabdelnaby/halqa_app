import 'package:equatable/equatable.dart';

/// مجال مهارات في صفحة الاكتشاف (مثل «البرمجة والتقنية»).
class SkillCategoryModel extends Equatable {
  const SkillCategoryModel({
    required this.id,
    required this.title,
    required this.description,
    required this.skillsCount,
    required this.iconKey,
  });

  factory SkillCategoryModel.fromMap(Map<String, dynamic> map) =>
      SkillCategoryModel(
        id: map['id'] as String,
        title: map['title'] as String,
        description: map['description'] as String,
        skillsCount: map['skills_count'] as int,
        iconKey: map['icon_key'] as String,
      );

  final String id;
  final String title;
  final String description;
  final int skillsCount;

  /// مفتاح نصي للأيقونة، تحوّله الواجهة إلى أيقونة (القاعدة لا تخزن أيقونات).
  final String iconKey;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'skills_count': skillsCount,
    'icon_key': iconKey,
  };

  @override
  List<Object> get props => [id, title, description, skillsCount, iconKey];
}
