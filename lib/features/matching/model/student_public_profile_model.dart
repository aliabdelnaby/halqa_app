import 'package:equatable/equatable.dart';

import '../../auth/model/student_profile_model.dart';
import '../../skills/model/profile_skill_model.dart';

/// الملف العام لطالب كما يراه زملاؤه. لا يحمل تاريخ الميلاد ولا العمر ولا
/// الجنس ولا وسائل التواصل، لأنها لا تظهر في الملف العام.
class StudentPublicProfileModel extends Equatable {
  const StudentPublicProfileModel({
    required this.id,
    required this.displayName,
    required this.username,
    required this.stage,
    required this.grade,
    required this.bio,
    required this.teaches,
    required this.learns,
    required this.completedSessions,
    required this.points,
  });

  factory StudentPublicProfileModel.fromMap(Map<String, dynamic> map) {
    List<ProfileSkillModel> skills(String key) => [
      for (final skill in map[key] as List)
        ProfileSkillModel.fromMap(skill as Map<String, dynamic>),
    ];
    return StudentPublicProfileModel(
      id: map['id'] as String,
      displayName: map['display_name'] as String,
      username: map['username'] as String,
      stage: EducationStage.values.byName(map['stage'] as String),
      grade: map['grade'] as int,
      bio: map['bio'] as String,
      teaches: skills('teaches'),
      learns: skills('learns'),
      completedSessions: map['completed_sessions'] as int,
      points: map['points'] as int,
    );
  }

  final String id;
  final String displayName;

  /// اسم المستخدم (لتأكيد الحظر ورسالته).
  final String username;
  final EducationStage stage;
  final int grade;

  /// نبذة يكتبها الطالب عن نفسه.
  final String bio;

  /// المهارات التي يستطيع تعليمها، والتي يرغب في تعلمها.
  final List<ProfileSkillModel> teaches;
  final List<ProfileSkillModel> learns;

  final int completedSessions;
  final int points;

  /// «مهارات يشاركها» هي المهارات التي يعلّمها.
  int get sharedSkillsCount => teaches.length;

  /// الاسم الأول وحده، للجمل القصيرة مثل «زميلي (فهد) يعلّمني».
  String get firstName => displayName.trim().split(RegExp(r'\s+')).first;

  Map<String, dynamic> toMap() => {
    'id': id,
    'display_name': displayName,
    'username': username,
    'stage': stage.name,
    'grade': grade,
    'bio': bio,
    'teaches': [for (final s in teaches) s.toMap()],
    'learns': [for (final s in learns) s.toMap()],
    'completed_sessions': completedSessions,
    'points': points,
  };

  @override
  List<Object> get props => [
    id,
    displayName,
    username,
    stage,
    grade,
    bio,
    teaches,
    learns,
    completedSessions,
    points,
  ];
}
