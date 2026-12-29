import '../model/auth_session_status.dart';
import '../model/contact_target_model.dart';
import '../model/registration_model.dart';
import '../model/student_profile_model.dart';
import 'auth_repository.dart';

/// مصادقة وهمية لتجربة الواجهة: تقبل أي بيانات وأي رمز بعد تأخير قصير
/// يشبه الشبكة.
class MockAuthRepository implements AuthRepository {
  const MockAuthRepository({this.delay = const Duration(milliseconds: 800)});

  final Duration delay;

  Future<void> _wait() => Future<void>.delayed(delay);

  // الوهمي لا يحفظ جلسة، فكل فتح يبدأ من البوابة.
  @override
  Future<AuthSessionStatus> sessionStatus() async =>
      AuthSessionStatus.signedOut;

  @override
  Future<void> signIn({required String identifier, required String password}) =>
      _wait();

  @override
  Future<void> sendRecoveryCode(ContactTargetModel target) => _wait();

  @override
  Future<void> verifyRecoveryCode(ContactTargetModel target, String code) =>
      _wait();

  @override
  Future<void> resetPassword(String newPassword) => _wait();

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) => _wait();

  @override
  Future<void> requestEmailChange({
    required String currentPassword,
    required String newEmail,
  }) => _wait();

  @override
  Future<void> resendEmailChangeCode(String newEmail) => _wait();

  @override
  Future<void> confirmEmailChange(String newEmail, String code) => _wait();

  @override
  Future<void> register(RegistrationModel registration) => _wait();

  @override
  Future<void> resendRegistrationCode(ContactTargetModel target) => _wait();

  @override
  Future<void> verifyRegistrationCode(ContactTargetModel target, String code) =>
      _wait();

  @override
  Future<void> saveStudentProfile(StudentProfileModel profile) => _wait();

  @override
  Future<void> acceptConsents() => _wait();

  @override
  Future<void> signOut() => _wait();

  @override
  Future<void> deleteAccount() => _wait();
}
