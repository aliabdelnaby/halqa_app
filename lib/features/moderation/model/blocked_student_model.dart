import 'package:equatable/equatable.dart';

/// طالب حظره الطالب الحالي. نحفظ ما يكفي لعرضه في قائمة الحظر فقط.
class BlockedStudentModel extends Equatable {
  const BlockedStudentModel({
    required this.id,
    required this.username,
    required this.displayName,
  });

  factory BlockedStudentModel.fromMap(Map<String, dynamic> map) =>
      BlockedStudentModel(
        id: map['id'] as String,
        username: map['username'] as String,
        displayName: map['display_name'] as String,
      );

  final String id;
  final String username;
  final String displayName;

  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'display_name': displayName,
  };

  @override
  List<Object> get props => [id, username, displayName];
}
