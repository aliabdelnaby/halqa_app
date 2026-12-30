import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/admin_repository.dart';
import '../model/admin_settings_model.dart';
import '../model/admin_subject_model.dart';
import 'admin_settings_state.dart';

/// تبويب الإعدادات: المواد (إضافة وتعديل وإيقاف) ومدد الاحتفاظ. كل إجراء
/// يرجع false عند الفشل لتعرض الشاشة رسالة، ثم تُعاد الإعدادات من المستودع.
class AdminSettingsCubit extends Cubit<AdminSettingsState> {
  AdminSettingsCubit(this._repository) : super(const AdminSettingsState());

  final AdminRepository _repository;

  /// [quiet] للسحب للتحديث: تبقى البيانات الظاهرة، وعند الفشل يرجع false.
  Future<bool> load({bool quiet = false}) async {
    final keep = quiet && state.status == LoadStatus.success;
    if (!keep) emit(state.copyWith(status: LoadStatus.loading));
    try {
      final settings = await _repository.fetchSettings();
      if (!isClosed) {
        emit(state.copyWith(status: LoadStatus.success, settings: settings));
      }
      return true;
    } catch (_) {
      if (!isClosed && !keep) emit(state.copyWith(status: LoadStatus.failure));
      return false;
    }
  }

  /// المفتاح يتبدّل فوراً، ويرجع لحاله إن فشل الحفظ.
  Future<bool> setSubjectActive(AdminSubjectModel subject, bool active) async {
    final settings = state.settings;
    if (settings == null || state.isBusy) return false;
    emit(
      state.copyWith(
        settings: settings.copyWith(
          subjects: [
            for (final s in settings.subjects)
              s.id == subject.id ? s.copyWith(isActive: active) : s,
          ],
        ),
      ),
    );
    final done = await _run(
      () => _repository.setSubjectActive(subject.id, active: active),
    );
    if (!done && !isClosed) emit(state.copyWith(settings: settings));
    return done;
  }

  Future<bool> saveSubject(AdminSubjectDraft draft) =>
      _run(() => _repository.saveSubject(draft));

  Future<bool> setRetention(AdminRetention retention, int days) =>
      _run(() => _repository.setRetention(retention, days));

  Future<bool> _run(Future<void> Function() call) async {
    if (state.isBusy) return false;
    emit(state.copyWith(isBusy: true));
    try {
      await call();
      final settings = await _repository.fetchSettings();
      if (!isClosed) emit(state.copyWith(settings: settings, isBusy: false));
      return true;
    } catch (_) {
      if (!isClosed) emit(state.copyWith(isBusy: false));
      return false;
    }
  }
}
