import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/profile_repository.dart';
import '../model/weekly_availability_model.dart';
import 'profile_completion_state.dart';

/// إكمال الملف: يحمّل الحساب والأوقات، ويحفظ كل اختيار فوراً. يتحدث الحساب
/// بعد تعديل الملف أو المهارات من الصفحات التي تفتحها الخطوات.
class ProfileCompletionCubit extends Cubit<ProfileCompletionState> {
  ProfileCompletionCubit(this._repository)
    : super(const ProfileCompletionState()) {
    _changes = _repository.changes.listen((_) => _refreshAccount());
  }

  final ProfileRepository _repository;
  late final StreamSubscription<void> _changes;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final (account, availability) = await (
        _repository.fetchCurrentAccount(),
        _repository.fetchAvailability(),
      ).wait;
      if (isClosed) return;
      emit(
        state.copyWith(
          status: LoadStatus.success,
          account: account,
          availability: availability,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void toggle(AvailabilitySlot slot) => _save(state.availability.toggle(slot));

  void clearAll() => _save(const WeeklyAvailabilityModel());

  /// يعرض الاختيار فوراً ثم يحفظه، وعند الفشل يعيد ما كان إن لم يتغير بعده.
  Future<void> _save(WeeklyAvailabilityModel next) async {
    final previous = state.availability;
    if (next == previous) return;
    emit(state.copyWith(availability: next));
    try {
      await _repository.updateAvailability(next);
    } catch (_) {
      if (!isClosed && state.availability == next) {
        emit(state.copyWith(availability: previous, saveFailed: true));
      }
    }
  }

  /// بلا هياكل تحميل حتى لا يختفي الجدول أثناء التحديث.
  Future<void> _refreshAccount() async {
    try {
      final account = await _repository.fetchCurrentAccount();
      if (!isClosed) emit(state.copyWith(account: account));
    } catch (_) {
      // يبقى الحساب السابق ظاهراً، ويتحدث في المرة القادمة.
    }
  }

  @override
  Future<void> close() async {
    await _changes.cancel();
    return super.close();
  }
}
