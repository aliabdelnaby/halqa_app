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
  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل لا تُستبدل بصفحة
  /// الخطأ بل يرجع false لتعرض الشاشة رسالة.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (state.status != LoadStatus.success) {
      emit(state.copyWith(status: LoadStatus.loading));
    }
    try {
      final skills = await _repository.fetchMySkills();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, skills: skills));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  void selectTab(SkillKind tab) => emit(state.copyWith(tab: tab));
}
