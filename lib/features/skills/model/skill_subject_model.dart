import 'package:equatable/equatable.dart';

/// مجموعة المادة في قائمة الاختيار. [custom] لمهارة كتبها الطالب بـ«أخرى».
enum SkillSubjectGroup { core, elective, custom }

/// مادة أو مهارة يمكن إضافتها لـ«مهاراتي»، مع تصنيفها وأيقونتها.
class SkillSubjectModel extends Equatable {
  const SkillSubjectModel({
    required this.id,
    required this.title,
    required this.group,
    required this.iconKey,
    this.categoryTitle,
    this.otherTitle,
  });

  /// مهارة يكتبها الطالب بـ«أخرى». المعرّف مؤقت حتى تُنشئه القاعدة.
  factory SkillSubjectModel.custom(String title, {String? id}) =>
      SkillSubjectModel(
        id: id ?? 'custom-${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        group: SkillSubjectGroup.custom,
        iconKey: customIconKey,
      );

  factory SkillSubjectModel.fromMap(Map<String, dynamic> map) =>
      SkillSubjectModel(
        id: map['id'] as String,
        title: map['title'] as String,
        group: SkillSubjectGroup.values.byName(map['group'] as String),
        iconKey: map['icon_key'] as String,
        categoryTitle: map['category_title'] as String?,
      );

  /// أقصى طول لاسم المهارة المكتوبة بـ«أخرى».
  static const int maxCustomTitleLength = 40;

  /// أيقونة عامة للمهارة المكتوبة (يحوّلها skillIconData للمصباح).
  static const String customIconKey = 'custom';

  final String id;
  final String title;
  final SkillSubjectGroup group;

  /// مفتاح نصي للأيقونة تحوّله الواجهة بـ skillIconData.
  final String iconKey;

  /// تصنيف المادة الظاهر في بطاقتها. null للمهارة المكتوبة فتظهر «أخرى».
  final String? categoryTitle;

  /// اسم المادة باللغة الأخرى إن وُجد، حتى يُعرف أنها في القائمة إذا كتبها
  /// الطالب بـ«أخرى» بأي من اللغتين.
  final String? otherTitle;

  bool get isCustom => group == SkillSubjectGroup.custom;

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'group': group.name,
    'icon_key': iconKey,
    'category_title': categoryTitle,
  };

  @override
  List<Object?> get props => [
    id,
    title,
    group,
    iconKey,
    categoryTitle,
    otherTitle,
  ];
}
