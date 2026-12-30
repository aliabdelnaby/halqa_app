import '../model/auth_session_status.dart';
import '../model/contact_target_model.dart';
import '../model/registration_model.dart';
import '../model/student_profile_model.dart';

/// واجهة المصادقة. التنفيذ الحالي وهمي (Mock)، وربط Supabase Auth ومزود OTP
/// مؤجلان حتى يُحسم قرار الدخول باسم المستخدم.
abstract interface class AuthRepository {
  /// الجلسة المحفوظة من فتح سابق، وأين توقف الطالب في التسجيل.
  Future<AuthSessionStatus> sessionStatus();

  /// [identifier] اسم المستخدم أو البريد (يُعرف البريد بـ«@»). يرمي
  /// [InvalidCredentialsException] إن كانت البيانات غير صحيحة،
  /// و[EmailNotConfirmedException] إن لم يُؤكد البريد بعد.
  Future<void> signIn({required String identifier, required String password});

  /// يرسل رمز الاستعادة. لا يكشف إن كان الحساب موجوداً (حفاظاً على الخصوصية).
  Future<void> sendRecoveryCode(ContactTargetModel target);

  /// يرمي [InvalidCodeException] إن كان الرمز خاطئاً أو منتهياً.
  Future<void> verifyRecoveryCode(ContactTargetModel target, String code);

  /// يعيّن كلمة المرور الجديدة بعد التحقق من الرمز.
  Future<void> resetPassword(String newPassword);

  /// يغيّر كلمة المرور من داخل الحساب بعد التأكد من الحالية.
  /// يرمي [InvalidCredentialsException] إن كانت الحالية غير صحيحة.
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// يتأكد من كلمة المرور الحالية ثم يرسل رمزاً للبريد الجديد. البريد لا
  /// يتغير حتى [confirmEmailChange]. يرمي [InvalidCredentialsException]
  /// للحالية الخاطئة، و[EmailUnavailableException] للبريد المستخدم أو الحالي.
  Future<void> requestEmailChange({
    required String currentPassword,
    required String newEmail,
  });

  Future<void> resendEmailChangeCode(String newEmail);

  /// يرمي [InvalidCodeException] إن كان الرمز خاطئاً أو منتهياً.
  Future<void> confirmEmailChange(String newEmail, String code);

  /// ينشئ الحساب ويرسل رمز التحقق لوسيلة التواصل.
  /// يرمي [UsernameTakenException] إن كان اسم المستخدم محجوزاً.
  Future<void> register(RegistrationModel registration);

  Future<void> resendRegistrationCode(ContactTargetModel target);

  /// يرمي [InvalidCodeException] إن كان الرمز خاطئاً أو منتهياً.
  Future<void> verifyRegistrationCode(ContactTargetModel target, String code);

  /// يحفظ الملف التعليمي بعد التحقق من وسيلة التواصل.
  Future<void> saveStudentProfile(StudentProfileModel profile);

  /// يسجّل موافقة ولي الأمر وإقرار الطالب (آخر خطوة في التسجيل).
  /// تحديد المربع ليس تحققاً حقيقياً من ولي الأمر.
  Future<void> acceptConsents();

  /// ينهي جلسة الطالب على هذا الجهاز.
  Future<void> signOut();

  /// يحذف حساب الطالب وبياناته نهائياً ثم ينهي جلسته.
  // TODO(supabase): مدة الاحتفاظ بعد الحذف (إن وُجدت) قرار مؤجل.
  Future<void> deleteAccount();
}

/// اسم المستخدم أو كلمة المرور غير صحيحة.
class InvalidCredentialsException implements Exception {
  const InvalidCredentialsException();
}

/// كلمة المرور صحيحة لكن البريد لم يُؤكد (تسجيل توقف عند الرمز). [target]
/// موجود في الدخول بالبريد فيُرسل إليه رمز جديد ويكمل التسجيل، وغائب في
/// الدخول باسم المستخدم لأن التطبيق لا يعرف البريد المرتبط به.
class EmailNotConfirmedException implements Exception {
  const EmailNotConfirmedException({this.target});

  final ContactTargetModel? target;
}

/// رمز التحقق غير صحيح أو انتهت صلاحيته.
class InvalidCodeException implements Exception {
  const InvalidCodeException();
}

/// البريد الجديد مستخدم في حساب آخر، أو هو البريد الحالي ([isCurrent]).
class EmailUnavailableException implements Exception {
  const EmailUnavailableException({this.isCurrent = false});

  final bool isCurrent;
}

/// اسم المستخدم محجوز لحساب آخر.
class UsernameTakenException implements Exception {
  const UsernameTakenException();
}
