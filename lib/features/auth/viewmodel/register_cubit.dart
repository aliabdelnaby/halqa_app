import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_repository.dart';
import '../model/contact_target_model.dart';
import '../model/country_dial_code_model.dart';
import '../model/registration_model.dart';
import 'auth_request_status.dart';
import 'register_state.dart';

/// يدير نموذج إنشاء الحساب وإرسال رمز التحقق.
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._repository) : super(const RegisterState());

  final AuthRepository _repository;

  void channelChanged(ContactChannel channel) =>
      emit(state.copyWith(channel: channel, status: AuthRequestStatus.idle));

  void genderChanged(StudentGender gender) =>
      emit(state.copyWith(gender: gender));

  void togglePasswordVisibility() =>
      emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible));

  void toggleConfirmVisibility() =>
      emit(state.copyWith(isConfirmVisible: !state.isConfirmVisible));

  /// يُستدعى بعد نجاح التحقق من النموذج، فالجنس مختار حتماً.
  /// [contact] الرقم المحلي أو البريد كما كتبه الطالب.
  Future<void> submit({
    required String username,
    required String password,
    required String contact,
  }) async {
    final gender = state.gender;
    if (state.isSubmitting || gender == null) return;
    final isPhone = state.channel == ContactChannel.phone;
    final target = ContactTargetModel(
      channel: state.channel,
      destination: isPhone
          ? '${appCountryDialCode.dialCode}${contact.trim()}'
          : contact.trim().toLowerCase(),
    );
    emit(state.copyWith(status: AuthRequestStatus.submitting));
    try {
      await _repository.register(
        RegistrationModel(
          username: username.trim(),
          password: password,
          contact: target,
          gender: gender,
        ),
      );
      if (!isClosed) {
        emit(state.copyWith(status: AuthRequestStatus.success, target: target));
      }
    } on UsernameTakenException {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.invalid));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: AuthRequestStatus.failure));
    }
  }
}
