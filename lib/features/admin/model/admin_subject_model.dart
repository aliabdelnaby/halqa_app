import 'package:equatable/equatable.dart';

/// مجموعة المادة في قائمة الإضافة عند الطالب.
enum AdminSubjectGroup { core, elective }

/// مادة دراسية في إعدادات المدير. الموقوفة تختفي من قائمة الإضافة وتبقى لمن
/// أضافها.
class AdminSubjectModel extends Equatable {
  const AdminSubjectModel({
    required this.id,
    required this.title,
    required this.group,
    this.titleEn,
    this.isActive = true,
  });

  factory AdminSubjectModel.fromMap(Map<String, dynamic> map) =>
      AdminSubjectModel(
        id: map['id'] as String,
        title: map['title'] as String,
        titleEn: map['title_en'] as String?,
        group: AdminSubjectGroup.values.byName(map['subject_group'] as String),
        isActive: map['is_active'] as bool? ?? true,
      );

  /// أقصى طول للاسم بالعربي والإنجليزي (قيد الجدول).
  static const int maxTitleLength = 40;

  final String id;
  final String title;
  final String? titleEn;
  final AdminSubjectGroup group;
  final bool isActive;

  AdminSubjectModel copyWith({bool? isActive}) => AdminSubjectModel(
    id: id,
    title: title,
    titleEn: titleEn,
    group: group,
    isActive: isActive ?? this.isActive,
  );

  @override
  List<Object?> get props => [id, title, titleEn, group, isActive];
}

/// ما يُرسل عند إضافة مادة ([id] = null) أو تعديلها.
typedef AdminSubjectDraft = ({
  String? id,
  String title,
  String? titleEn,
  AdminSubjectGroup group,
});
