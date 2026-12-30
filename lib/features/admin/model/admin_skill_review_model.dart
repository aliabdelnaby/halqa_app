import 'package:equatable/equatable.dart';

import '../../skills/model/my_skill_model.dart';

/// مهارة مكتوبة بـ«أخرى» تنتظر مراجعة المدير: اسمها ونوعها ووقتها وصاحبها.
/// تظهر للطلاب فوراً، والمدير يقبلها أو يحذفها.
class AdminSkillReviewModel extends Equatable {
  const AdminSkillReviewModel({
    required this.id,
    required this.title,
    required this.kind,
    required this.createdAt,
    required this.ownerId,
    this.ownerUsername,
    this.ownerName,
  });

  factory AdminSkillReviewModel.fromMap(Map<String, dynamic> map) =>
      AdminSkillReviewModel(
        id: map['id'] as String,
        title: map['title'] as String? ?? '',
        kind: SkillKind.values.byName(map['kind'] as String),
        createdAt: DateTime.parse(map['created_at'] as String).toLocal(),
        ownerId: map['owner_id'] as String,
        ownerUsername: map['owner_username'] as String?,
        ownerName: map['owner_name'] as String?,
      );

  final String id;
  final String title;
  final SkillKind kind;
  final DateTime createdAt;
  final String ownerId;
  final String? ownerUsername;
  final String? ownerName;

  @override
  List<Object?> get props => [
    id,
    title,
    kind,
    createdAt,
    ownerId,
    ownerUsername,
    ownerName,
  ];
}
