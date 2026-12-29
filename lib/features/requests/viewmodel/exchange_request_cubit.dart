import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/load_status.dart';
import '../data/exchange_requests_repository.dart';
import '../model/exchange_request_model.dart';
import 'exchange_request_state.dart';

/// يحمّل خيارات الطلب ويدير الاختيارات والموعد والأهداف والرسالة ثم يرسله.
class ExchangeRequestCubit extends Cubit<ExchangeRequestState> {
  ExchangeRequestCubit(this._requests, this.peerId, {DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(const ExchangeRequestState());

  final ExchangeRequestsRepository _requests;
  final String peerId;

  /// مصدر الوقت الحالي، يُستبدل في الاختبارات.
  final DateTime Function() _now;

  /// أول يوم وآخر يوم يمكن اختيارهما.
  DateTime get firstDate => _today;
  DateTime get lastDate =>
      _today.add(const Duration(days: ExchangeRequestModel.maxDaysAhead));

  DateTime get _today {
    final now = _now();
    return DateTime(now.year, now.month, now.day);
  }

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final options = await _requests.fetchOptions(peerId);
      if (isClosed) return;
      // أول مهارة من كل جهة مختارة مسبقاً كما في التصميم.
      emit(
        state.copyWith(
          status: LoadStatus.success,
          options: options,
          teachSkill: options.teachOptions.firstOrNull?.title,
          learnSkill: options.learnOptions.firstOrNull?.title,
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void selectTeachSkill(String title) =>
      emit(state.copyWith(teachSkill: title));

  void selectLearnSkill(String title) =>
      emit(state.copyWith(learnSkill: title));

  void selectDate(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    emit(_withPastCheck(state.copyWith(date: day)));
  }

  void selectStartMinutes(int minutes) =>
      emit(_withPastCheck(state.copyWith(startMinutes: minutes)));

  /// نص حقول الأهداف كلها بترتيبها، تُرسل كاملة بعد كل تعديل أو حذف.
  void updateGoals(List<String> goals) =>
      emit(state.copyWith(goals: List.unmodifiable(goals)));

  void updateMessage(String message) => emit(state.copyWith(message: message));

  /// الموعد يجب أن يكون في المستقبل حسب قواعد المنتج.
  ExchangeRequestState _withPastCheck(ExchangeRequestState s) =>
      s.copyWith(isTimeInPast: s.startsAt?.isAfter(_now()) == false);

  Future<void> submit() async {
    // نعيد الفحص لحظة الإرسال، فقد يمضي الوقت والصفحة مفتوحة.
    final checked = _withPastCheck(state);
    if (!checked.canSubmit) {
      emit(checked);
      return;
    }
    emit(checked.copyWith(submitStatus: SubmitStatus.submitting));
    final message = state.message.trim();
    try {
      await _requests.sendRequest(
        ExchangeRequestModel(
          peerId: peerId,
          teachSkill: state.teachSkill!,
          learnSkill: state.learnSkill!,
          startsAt: state.startsAt!,
          goals: state.filledGoals,
          message: message.isEmpty ? null : message,
        ),
      );
      if (!isClosed) emit(state.copyWith(submitStatus: SubmitStatus.success));
    } on ExchangeConflictException catch (e) {
      if (isClosed) return;
      emit(
        state.copyWith(
          submitStatus: switch (e.conflict) {
            ExchangeConflict.duplicateRequest => SubmitStatus.duplicate,
            ExchangeConflict.scheduleConflict => SubmitStatus.conflict,
            ExchangeConflict.tooManyPending => SubmitStatus.tooManyPending,
          },
        ),
      );
    } catch (_) {
      if (!isClosed) emit(state.copyWith(submitStatus: SubmitStatus.failure));
    }
  }
}
