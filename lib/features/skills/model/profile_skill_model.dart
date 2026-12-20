import 'package:equatable/equatable.dart';

/// مهارة في الملف الشخصي للطالب: اسمها ووصف قصير لما يقدّمه أو يريده فيها.
class ProfileSkillModel extends Equatable {
  const ProfileSkillModel({
    required this.title,
    required this.description,
    required this.iconKey,
  });

  factory ProfileSkillModel.fromMap(Map<String, dynamic> map) =>
      ProfileSkillModel(
        title: map['title'] as String,
        description: map['description'] as String,
        iconKey: map['icon_key'] as String,
      );

  final String title;
  final String description;

  /// مفتاح نصي للأيقونة تحوّله الواجهة بـ skillIconData.
  final String iconKey;

  Map<String, dynamic> toMap() => {
    'title': title,
    'description': description,
    'icon_key': iconKey,
  };

  @override
  List<Object> get props => [title, description, iconKey];
}
