import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';

/// نتيجة النموذج بعد الحفظ أو الحذف، تعرضها «مهاراتي» في رسالة.
enum SkillFormResult { added, updated, deleted }

/// مراحل الحفظ أو الحذف بعد الضغط.
enum SkillFormSubmit { idle, saving, deleting, failure }

/// حالة نموذج إضافة مهارة أو تعديلها.
class SkillFormState extends Equatable {
  const SkillFormState({
    this.status = LoadStatus.loading,
    this.subjects = const [],
    this.editing,
    this.kind = SkillKind.teach,
    this.subjectId,
    this.level,
    this.lessons = '',
    this.submit = SkillFormSubmit.idle,
    this.result,
  });

  final LoadStatus status;

  /// المواد المتاحة: ما لم يُضف بعد، والمادة التي تُعدَّل.
  final List<SkillSubjectModel> subjects;

  /// المهارة الأصلية عند التعديل.
  final MySkillModel? editing;

  final SkillKind kind;
  final String? subjectId;

  /// مستوى الإتقان لمهارة التعليم (مهارة التعلم مبتدئ دائماً).
  final SkillLevel? level;
  final String lessons;
  final SkillFormSubmit submit;

  /// تُضبط مرة واحدة بعد نجاح الحفظ أو الحذف فتُغلق الصفحة.
  final SkillFormResult? result;

  bool get isEditing => editing != null;
  bool get isBusy =>
      submit == SkillFormSubmit.saving || submit == SkillFormSubmit.deleting;

  SkillSubjectModel? get subject =>
      subjects.where((s) => s.id == subjectId).firstOrNull;

  SkillLevel? get effectiveLevel =>
      kind == SkillKind.learn ? SkillLevel.beginner : level;

  bool get canSave => subject != null && effectiveLevel != null && !isBusy;

  SkillFormState copyWith({
    LoadStatus? status,
    List<SkillSubjectModel>? subjects,
    MySkillModel? editing,
    SkillKind? kind,
    String? subjectId,
    SkillLevel? level,
    String? lessons,
    SkillFormSubmit? submit,
    SkillFormResult? result,
  }) => SkillFormState(
    status: status ?? this.status,
    subjects: subjects ?? this.subjects,
    editing: editing ?? this.editing,
    kind: kind ?? this.kind,
    subjectId: subjectId ?? this.subjectId,
    level: level ?? this.level,
    lessons: lessons ?? this.lessons,
    submit: submit ?? this.submit,
    result: result ?? this.result,
  );

  @override
  List<Object?> get props => [
    status,
    subjects,
    editing,
    kind,
    subjectId,
    level,
    lessons,
    submit,
    result,
  ];
}
