import 'package:equatable/equatable.dart';

import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../../skills/model/my_skill_model.dart';
import 'match_subject.dart';

/// طالب مقترح للتبادل. المقترحون دائماً من الجنس نفسه وضمن التوافق العمري
/// والدراسي، فلا نحمل تاريخ ميلاد ولا عمراً.
class MatchSuggestionModel extends Equatable {
  const MatchSuggestionModel({
    required this.id,
    required this.displayName,
    required this.username,
    required this.gender,
    required this.stage,
    required this.grade,
    required this.teaches,
    required this.learns,
    required this.score,
    this.rating,
    required this.completedExchanges,
    required this.teachLevel,
    required this.subjects,
    required this.reasonLearn,
    this.reasonTeach,
    this.isMutual = false,
  });

  factory MatchSuggestionModel.fromMap(Map<String, dynamic> map) =>
      MatchSuggestionModel(
        id: map['id'] as String,
        displayName: map['display_name'] as String,
        username: map['username'] as String,
        gender: StudentGender.values.byName(map['gender'] as String),
        stage: EducationStage.values.byName(map['stage'] as String),
        grade: map['grade'] as int,
        teaches: List<String>.from(map['teaches'] as List),
        learns: List<String>.from(map['learns'] as List),
        score: map['score'] as int,
        rating: (map['rating'] as num?)?.toDouble(),
        completedExchanges: map['completed_exchanges'] as int,
        teachLevel: SkillLevel.values.byName(map['teach_level'] as String),
        subjects: [
          for (final s in map['subjects'] as List)
            MatchSubject.values.byName(s as String),
        ],
        reasonLearn: map['reason_learn'] as String,
        reasonTeach: map['reason_teach'] as String?,
        isMutual: map['is_mutual'] as bool? ?? false,
      );

  final String id;
  final String displayName;

  /// اسم المستخدم الظاهر في بطاقة التطابق.
  final String username;
  final StudentGender gender;
  final EducationStage stage;
  final int grade;

  /// المهارات التي يعلّمها المقترح، والتي يريد تعلمها.
  final List<String> teaches;
  final List<String> learns;

  /// متبادل: كل طرف يعلّم الآخر. وإلا فالتطابق من طرف واحد (هو يعلّمك).
  final bool isMutual;

  /// نسبة التطابق من 0 إلى 100. تأتي جاهزة من الخادم (الحساب مؤجل).
  final int score;

  /// متوسط النجوم، أو null لمن لم يُقيَّم بعد فيظهر «جديد».
  final double? rating;
  final int completedExchanges;

  /// مستواه فيما يعلّمه، ومواده للتصفية.
  final SkillLevel teachLevel;
  final List<MatchSubject> subjects;

  /// سبب الترشيح: ما تتعلمه منه، وما تعلّمه أنت (للمتبادل فقط).
  final String reasonLearn;
  final String? reasonTeach;

  Map<String, dynamic> toMap() => {
    'id': id,
    'display_name': displayName,
    'username': username,
    'gender': gender.name,
    'stage': stage.name,
    'grade': grade,
    'teaches': teaches,
    'learns': learns,
    'score': score,
    'rating': rating,
    'completed_exchanges': completedExchanges,
    'teach_level': teachLevel.name,
    'subjects': [for (final s in subjects) s.name],
    'reason_learn': reasonLearn,
    'reason_teach': reasonTeach,
    'is_mutual': isMutual,
  };

  @override
  List<Object?> get props => [
    id,
    displayName,
    username,
    gender,
    stage,
    grade,
    teaches,
    learns,
    score,
    rating,
    completedExchanges,
    teachLevel,
    subjects,
    reasonLearn,
    reasonTeach,
    isMutual,
  ];
}
