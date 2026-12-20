import 'package:equatable/equatable.dart';

import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';

/// طالب مقترح للتبادل. المقترحون دائماً من الجنس نفسه وضمن التوافق العمري
/// والدراسي، فلا نحمل تاريخ ميلاد ولا عمراً.
class MatchSuggestionModel extends Equatable {
  const MatchSuggestionModel({
    required this.id,
    required this.displayName,
    required this.gender,
    required this.stage,
    required this.grade,
    required this.teaches,
    required this.learns,
    this.isMutual = false,
  });

  factory MatchSuggestionModel.fromMap(Map<String, dynamic> map) =>
      MatchSuggestionModel(
        id: map['id'] as String,
        displayName: map['display_name'] as String,
        gender: StudentGender.values.byName(map['gender'] as String),
        stage: EducationStage.values.byName(map['stage'] as String),
        grade: map['grade'] as int,
        teaches: List<String>.from(map['teaches'] as List),
        learns: List<String>.from(map['learns'] as List),
        isMutual: map['is_mutual'] as bool? ?? false,
      );

  final String id;
  final String displayName;
  final StudentGender gender;
  final EducationStage stage;
  final int grade;

  /// المهارات التي يعلّمها المقترح، والتي يريد تعلمها.
  final List<String> teaches;
  final List<String> learns;

  /// متبادل: كل طرف يعلّم الآخر. وإلا فالتطابق من طرف واحد.
  final bool isMutual;

  Map<String, dynamic> toMap() => {
    'id': id,
    'display_name': displayName,
    'gender': gender.name,
    'stage': stage.name,
    'grade': grade,
    'teaches': teaches,
    'learns': learns,
    'is_mutual': isMutual,
  };

  @override
  List<Object> get props => [
    id,
    displayName,
    gender,
    stage,
    grade,
    teaches,
    learns,
    isMutual,
  ];
}
