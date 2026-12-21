import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/my_skills_repository.dart';
import '../model/my_skill_model.dart';
import 'my_skills_state.dart';

/// يحمّل «مهاراتي» ويبدّل بين تبويبي التعليم والتعلم.
class MySkillsCubit extends Cubit<MySkillsState> {
  MySkillsCubit(this._repository) : super(const MySkillsState());

  final MySkillsRepository _repository;

  /// عند إعادة التحميل بعد الحفظ تبقى القائمة الحالية ظاهرة حتى تصل الجديدة.
  Future<void> load() async {
    if (state.status != LoadStatus.success) {
      emit(state.copyWith(status: LoadStatus.loading));
    }
    try {
      final skills = await _repository.fetchMySkills();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, skills: skills));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void selectTab(SkillKind tab) => emit(state.copyWith(tab: tab));
}
