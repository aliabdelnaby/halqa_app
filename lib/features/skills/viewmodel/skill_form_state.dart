import 'package:equatable/equatable.dart';

import '../../../core/utils/load_status.dart';
import '../model/my_skill_model.dart';
import '../model/skill_subject_model.dart';
import '../../sessions/model/chat_contact_filter.dart';
import '../model/skill_title.dart';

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
    this.isOther = false,
    this.customTitle = '',
    this.takenTitles = const {},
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

  /// اختار «أخرى» فيكتب اسم المهارة بنفسه في [customTitle].
  final bool isOther;
  final String customTitle;

  /// أسماء المهارات المضافة (عدا التي تُعدَّل) بصيغة المقارنة، حتى لا يتكرر
  /// الاسم المكتوب.
  final Set<String> takenTitles;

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
      isOther ? null : subjects.where((s) => s.id == subjectId).firstOrNull;

  bool get isCustomTitleEmpty => cleanSkillTitle(customTitle).isEmpty;

  bool get isCustomTitleTaken =>
      takenTitles.contains(normalizeSkillTitle(customTitle));

  /// مادة في القائمة بالاسم الذي كتبه بـ«أخرى»، فيختارها بدل كتابتها، لأن
  /// المكتوبة لا تتطابق مع من اختار المادة من القائمة.
  SkillSubjectModel? get existingSubject {
    if (!isOther) return null;
    final title = normalizeSkillTitle(customTitle);
    if (title.isEmpty) return null;
    return subjects
        .where(
          (s) => [
            s.title,
            ?s.otherTitle,
          ].any((t) => normalizeSkillTitle(t) == title),
        )
        .firstOrNull;
  }

  // اسم المهارة ودروسها يظهران في الملف العام، فلا وسيلة تواصل فيهما.
  bool get customTitleHasContact =>
      isOther && ChatContactFilter.hasContactInfo(customTitle);

  bool get lessonsHasContact => ChatContactFilter.hasContactInfo(lessons);

  bool get hasSubject => isOther
      ? !isCustomTitleEmpty &&
            !isCustomTitleTaken &&
            existingSubject == null &&
            !customTitleHasContact
      : subject != null;

  SkillLevel? get effectiveLevel =>
      kind == SkillKind.learn ? SkillLevel.beginner : level;

  bool get canSave =>
      hasSubject && effectiveLevel != null && !lessonsHasContact && !isBusy;

  SkillFormState copyWith({
    LoadStatus? status,
    List<SkillSubjectModel>? subjects,
    MySkillModel? editing,
    SkillKind? kind,
    String? subjectId,
    bool? isOther,
    String? customTitle,
    Set<String>? takenTitles,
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
    isOther: isOther ?? this.isOther,
    customTitle: customTitle ?? this.customTitle,
    takenTitles: takenTitles ?? this.takenTitles,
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
    isOther,
    customTitle,
    takenTitles,
    level,
    lessons,
    submit,
    result,
  ];
}
