import 'package:equatable/equatable.dart';

import 'skill_subject_model.dart';

/// نوع المهارة في «مهاراتي»: أستطيع تعليمها، أو أريد تعلمها.
enum SkillKind { teach, learn }

/// مستوى الإتقان. مهارة التعلم تبدأ دائماً بالمبتدئ.
enum SkillLevel { beginner, intermediate, advanced }

/// مهارة للطالب الحالي: المادة ونوعها ومستواه فيها والدروس التي يركّز عليها.
class MySkillModel extends Equatable {
  const MySkillModel({
    required this.subject,
    required this.kind,
    required this.level,
    this.lessons,
  });

  factory MySkillModel.fromMap(Map<String, dynamic> map) => MySkillModel(
    subject: SkillSubjectModel.fromMap(map['subject'] as Map<String, dynamic>),
    kind: SkillKind.values.byName(map['kind'] as String),
    level: SkillLevel.values.byName(map['level'] as String),
    lessons: map['lessons'] as String?,
  );

  /// أقصى طول لنص الدروس أو الوحدات الاختياري.
  static const int maxLessonsLength = 150;

  final SkillSubjectModel subject;
  final SkillKind kind;
  final SkillLevel level;
  final String? lessons;

  Map<String, dynamic> toMap() => {
    'subject': subject.toMap(),
    'kind': kind.name,
    'level': level.name,
    'lessons': lessons,
  };

  @override
  List<Object?> get props => [subject, kind, level, lessons];
}
