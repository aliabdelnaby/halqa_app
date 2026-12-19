/// واجهة المصادقة. التنفيذ الحالي وهمي (Mock)، وربط Supabase Auth مؤجل
/// حتى يُحسم قرار الدخول باسم المستخدم.
abstract interface class AuthRepository {
  /// يرمي [InvalidCredentialsException] إن كانت البيانات غير صحيحة.
  Future<void> signIn({required String username, required String password});
}

/// اسم المستخدم أو كلمة المرور غير صحيحة.
class InvalidCredentialsException implements Exception {
  const InvalidCredentialsException();
}
