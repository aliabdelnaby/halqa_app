import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/my_skills_repository.dart';
import '../model/my_skill_model.dart';
import 'skill_form_state.dart';

/// نموذج إضافة مهارة أو تعديلها (بالمادة نفسها أو بغيرها) أو حذفها.
class SkillFormCubit extends Cubit<SkillFormState> {
  SkillFormCubit(
    this._repository, {
    SkillKind initialKind = SkillKind.teach,
    this.editSubjectId,
  }) : super(SkillFormState(kind: initialKind));

  final MySkillsRepository _repository;

  /// معرّف مادة المهارة المراد تعديلها، أو null للإضافة.
  final String? editSubjectId;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (subjects, skills) = await (
        _repository.fetchSubjects(),
        _repository.fetchMySkills(),
      ).wait;
      if (isClosed) return;
      final editing = skills
          .where((s) => s.subject.id == editSubjectId)
          .firstOrNull;
      if (editSubjectId != null && editing == null) {
        emit(state.copyWith(status: LoadStatus.failure));
        return;
      }
      // المادة لا تتكرر في القائمتين، فنخفي المضاف إلا المادة التي تُعدَّل.
      final taken = {
        for (final s in skills)
          if (s != editing) s.subject.id,
      };
      final loaded = state.copyWith(
        status: LoadStatus.success,
        subjects: [
          for (final s in subjects)
            if (!taken.contains(s.id)) s,
        ],
      );
      emit(switch (editing) {
        final e? => loaded.copyWith(
          editing: e,
          kind: e.kind,
          subjectId: e.subject.id,
          level: e.level,
          lessons: e.lessons ?? '',
        ),
        null => loaded,
      });
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void selectKind(SkillKind kind) => emit(state.copyWith(kind: kind));

  void selectSubject(String id) => emit(state.copyWith(subjectId: id));

  void selectLevel(SkillLevel level) => emit(state.copyWith(level: level));

  void updateLessons(String lessons) => emit(state.copyWith(lessons: lessons));

  Future<void> save() async {
    if (!state.canSave) return;
    final lessons = state.lessons.trim();
    final skill = MySkillModel(
      subject: state.subject!,
      kind: state.kind,
      level: state.effectiveLevel!,
      lessons: lessons.isEmpty ? null : lessons,
    );
    await _submit(
      SkillFormSubmit.saving,
      state.isEditing ? SkillFormResult.updated : SkillFormResult.added,
      () => _repository.saveSkill(skill, replacing: state.editing),
    );
  }

  Future<void> delete() async {
    final editing = state.editing;
    if (editing == null || state.isBusy) return;
    await _submit(
      SkillFormSubmit.deleting,
      SkillFormResult.deleted,
      () => _repository.deleteSkill(editing),
    );
  }

  Future<void> _submit(
    SkillFormSubmit busy,
    SkillFormResult result,
    Future<void> Function() action,
  ) async {
    emit(state.copyWith(submit: busy));
    try {
      await action();
      if (!isClosed) {
        emit(state.copyWith(submit: SkillFormSubmit.idle, result: result));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(submit: SkillFormSubmit.failure));
    }
  }
}
