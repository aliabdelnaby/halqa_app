import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import '../model/country_dial_code_model.dart';
import '../model/contact_target_model.dart';
import 'auth_request_status.dart';
import 'recover_account_state.dart';

/// يدير اختيار وسيلة الاستعادة وإرسال الرمز.
class RecoverAccountCubit extends Cubit<RecoverAccountState> {
  RecoverAccountCubit(this._repository) : super(const RecoverAccountState());

  final AuthRepository _repository;

  void channelChanged(ContactChannel channel) =>
      emit(state.copyWith(channel: channel, status: AuthRequestStatus.idle));

  /// [value] الرقم المحلي أو البريد كما كتبه الطالب (بعد التحقق من صيغته).
  Future<void> submit(String value) async {
    if (state.isSubmitting) return;
    final isPhone = state.channel == ContactChannel.phone;
    final target = ContactTargetModel(
      channel: state.channel,
      destination: isPhone
          ? '${appCountryDialCode.dialCode}${value.trim()}'
          : value.trim().toLowerCase(),
    );
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.sendRecoveryCode(target);
      if (!isClosed) {
        emit(state.copyWith(status: AuthRequestStatus.success, target: target));
      }
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}
