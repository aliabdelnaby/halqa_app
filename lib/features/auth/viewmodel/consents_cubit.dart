import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import 'auth_request_status.dart';
import 'consents_state.dart';

/// يدير مربعي الموافقة وإرسالهما (آخر خطوة في التسجيل).
class ConsentsCubit extends Cubit<ConsentsState> {
  ConsentsCubit(this._repository) : super(const ConsentsState());

  final AuthRepository _repository;

  void guardianToggled() =>
      emit(state.copyWith(guardianAccepted: !state.guardianAccepted));

  void studentToggled() =>
      emit(state.copyWith(studentAccepted: !state.studentAccepted));

  Future<void> submit() async {
    if (state.isSubmitting || !state.canSubmit) return;
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.acceptConsents();
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.success));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}
