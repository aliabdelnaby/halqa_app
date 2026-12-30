import 'package:supabase_flutter/supabase_flutter.dart';

import '../model/auth_session_status.dart';
import '../model/contact_target_model.dart';
import '../model/registration_model.dart';
import '../model/student_profile_model.dart';
import 'auth_repository.dart';

/// المصادقة عبر Supabase Auth. البريد وحده الآن (رمز OTP في الإيميل)،
/// والدخول باسم المستخدم عبر Edge Function `username-login` فلا يرى
/// التطبيق البريد المرتبط باسم المستخدم.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client);

  final SupabaseClient _client;

  GoTrueClient get _auth => _client.auth;

  // البريد بحروف صغيرة حتى لا يتكرر الحساب بسبب حالة الحروف.
  String _email(ContactTargetModel target) =>
      target.destination.trim().toLowerCase();

  @override
  Future<AuthSessionStatus> sessionStatus() async {
    // Supabase.initialize يستعيد الجلسة المحفوظة ويجددها قبل هذه اللحظة.
    final user = _auth.currentUser;
    if (user == null) return AuthSessionStatus.signedOut;
    try {
      final row = await _client
          .from('profiles')
          .select('role, stage, consents_accepted_at, suspended_at')
          .eq('id', user.id)
          .maybeSingle();
      // الحساب حُذف من الخادم: ننهي الجلسة المحلية ونعود للبوابة.
      if (row == null) {
        await _auth.signOut(scope: SignOutScope.local);
        return AuthSessionStatus.signedOut;
      }
      // المدير بلا ملف طالب، فيُعرف بدوره قبل فحص المرحلة والموافقات.
      if (row['role'] == 'admin') return AuthSessionStatus.admin;
      // أوقفه المدير: لا يبقى داخل التطبيق.
      if (row['suspended_at'] != null) {
        await _auth.signOut(scope: SignOutScope.local);
        return AuthSessionStatus.suspended;
      }
      if (row['stage'] == null) return AuthSessionStatus.needsProfile;
      if (row['consents_accepted_at'] == null) {
        return AuthSessionStatus.needsConsents;
      }
      return AuthSessionStatus.signedIn;
    } catch (_) {
      // بلا إنترنت لا نطرد الطالب: التبويبات تعرض حالات الخطأ بنفسها.
      return AuthSessionStatus.signedIn;
    }
  }

  @override
  Future<void> signIn({
    required String identifier,
    required String password,
  }) async {
    final value = identifier.trim();
    // البريد يكتبه الطالب بنفسه فيدخل به مباشرة؛ واسم المستخدم يمر بالخادم
    // حتى لا يرى التطبيق البريد المرتبط به.
    if (value.contains('@')) return _signInWithEmail(value, password);
    final FunctionResponse response;
    try {
      response = await _client.functions.invoke(
        'username-login',
        body: {'username': value, 'password': password},
      );
    } on FunctionException catch (e) {
      // 401 = بيانات خاطئة، و403 = بريد غير مؤكد، وغيرهما خطأ شبكة أو خادم
      // يظهر كفشل عام.
      if (e.status == 403) throw const EmailNotConfirmedException();
      if (e.status == 401 || e.status == 400) {
        throw const InvalidCredentialsException();
      }
      rethrow;
    }
    final data = response.data as Map<String, dynamic>;
    await _auth.setSession(data['refresh_token'] as String);
  }

  /// الرد نفسه للبريد غير المسجل وكلمة المرور الخاطئة، كما في اسم المستخدم،
  /// فلا يُعرف إن كان البريد مسجلاً. والبريد غير المؤكد لا يذكره Supabase إلا
  /// بعد صحة كلمة المرور، فنرسل له رمزاً جديداً ليكمل التسجيل. انقطاع الشبكة
  /// يبقى فشلاً عاماً.
  Future<void> _signInWithEmail(String email, String password) async {
    try {
      await _auth.signInWithPassword(email: email, password: password);
    } on AuthException catch (e) {
      if (e.code == 'email_not_confirmed') {
        final target = ContactTargetModel(
          channel: ContactChannel.email,
          destination: email.toLowerCase(),
        );
        // فشل الإرسال (حد الإرسال مثلاً) لا يمنع صفحة الرمز وفيها «إعادة الإرسال».
        try {
          await resendRegistrationCode(target);
        } catch (_) {}
        throw EmailNotConfirmedException(target: target);
      }
      if (e.code == 'invalid_credentials') {
        throw const InvalidCredentialsException();
      }
      rethrow;
    }
  }

  @override
  Future<void> sendRecoveryCode(ContactTargetModel target) =>
      // لا يكشف Supabase إن كان البريد مسجلاً، وهذا ما نريده.
      _auth.resetPasswordForEmail(_email(target));

  @override
  Future<void> verifyRecoveryCode(ContactTargetModel target, String code) =>
      _verify(target, code, OtpType.recovery);

  // رمز الاستعادة يفتح جلسة ليُسمح بتغيير كلمة المرور، فنغلقها بعده:
  // الاستعادة تنتهي بصفحة الدخول، وبقاء الجلسة كان يفتح الرئيسية عند
  // تشغيل التطبيق التالي بلا دخول. والخروج يشمل الأجهزة الأخرى أيضاً، لأن
  // من نسي كلمة المرور قد يكون غيرها لأن أحداً عرفها.
  @override
  Future<void> resetPassword(String newPassword) async {
    await _auth.updateUser(UserAttributes(password: newPassword));
    await _auth.signOut();
  }

  // البريد من جلسة الطالب نفسه، فيُتحقق من الحالية بتسجيل دخول جديد
  // (يجدد الجلسة أيضاً فيقبل الخادم تغيير كلمة المرور).
  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    await _checkPassword(currentPassword);
    await _auth.updateUser(UserAttributes(password: newPassword));
  }

  Future<void> _checkPassword(String password) async {
    try {
      await _auth.signInWithPassword(
        email: _auth.currentUser!.email!,
        password: password,
      );
    } on AuthException catch (e) {
      // انقطاع الشبكة ليس كلمة مرور خاطئة.
      if (e.code == 'invalid_credentials') {
        throw const InvalidCredentialsException();
      }
      rethrow;
    }
  }

  // يحتاج إيقاف «Secure email change» في Supabase حتى يكفي رمز البريد
  // الجديد، فالتأكد من كلمة المرور يقوم مقام تأكيد البريد القديم.
  @override
  Future<void> requestEmailChange({
    required String currentPassword,
    required String newEmail,
  }) async {
    final email = newEmail.trim().toLowerCase();
    if (email == _auth.currentUser!.email?.toLowerCase()) {
      throw const EmailUnavailableException(isCurrent: true);
    }
    await _checkPassword(currentPassword);
    try {
      await _auth.updateUser(UserAttributes(email: email));
    } on AuthException catch (e) {
      if (e.code == 'email_exists') throw const EmailUnavailableException();
      rethrow;
    }
  }

  @override
  Future<void> resendEmailChangeCode(String newEmail) => _auth.resend(
    type: OtpType.emailChange,
    email: newEmail.trim().toLowerCase(),
  );

  @override
  Future<void> confirmEmailChange(String newEmail, String code) async {
    try {
      await _auth.verifyOTP(
        email: newEmail.trim().toLowerCase(),
        token: code,
        type: OtpType.emailChange,
      );
    } on AuthException {
      throw const InvalidCodeException();
    }
  }

  @override
  Future<void> register(RegistrationModel registration) async {
    // يحذف أولاً تسجيلاً متروكاً بالبريد نفسه قبل تأكيده، فيكمل صاحبه باسمه.
    final available = await _client.rpc<bool>(
      'prepare_signup',
      params: {
        'p_username': registration.username,
        'p_email': _email(registration.contact),
      },
    );
    if (!available) throw const UsernameTakenException();
    // الملف يُنشأ على الخادم من البيانات الإضافية (والدور طالب دائماً).
    await _auth.signUp(
      email: _email(registration.contact),
      password: registration.password,
      data: {
        'username': registration.username,
        'gender': registration.gender.name,
      },
    );
  }

  @override
  Future<void> resendRegistrationCode(ContactTargetModel target) =>
      _auth.resend(type: OtpType.signup, email: _email(target));

  @override
  Future<void> verifyRegistrationCode(ContactTargetModel target, String code) =>
      _verify(target, code, OtpType.signup);

  Future<void> _verify(
    ContactTargetModel target,
    String code,
    OtpType type,
  ) async {
    try {
      await _auth.verifyOTP(email: _email(target), token: code, type: type);
    } on AuthException {
      throw const InvalidCodeException();
    }
  }

  String get _userId => _auth.currentUser!.id;

  @override
  Future<void> saveStudentProfile(StudentProfileModel profile) async {
    final map = profile.toMap();
    // تاريخ الميلاد داخلي فقط، فيُحفظ بعيداً عن الملف العام.
    final birthDate = map.remove('birth_date');
    await _client.from('profiles').update(map).eq('id', _userId);
    await _client
        .from('student_private')
        .update({'birth_date': birthDate})
        .eq('id', _userId);
  }

  @override
  Future<void> acceptConsents() => _client
      .from('profiles')
      .update({
        'consents_accepted_at': DateTime.now().toUtc().toIso8601String(),
      })
      .eq('id', _userId);

  @override
  Future<void> signOut() => _auth.signOut();

  @override
  Future<void> deleteAccount() async {
    await _client.functions.invoke('delete-account');
    // الحساب حُذف على الخادم، فننهي الجلسة على الجهاز فقط.
    await _auth.signOut(scope: SignOutScope.local);
  }
}
