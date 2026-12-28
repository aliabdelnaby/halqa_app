import 'package:supabase_flutter/supabase_flutter.dart';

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
  Future<void> signIn({
    required String username,
    required String password,
  }) async {
    final FunctionResponse response;
    try {
      response = await _client.functions.invoke(
        'username-login',
        body: {'username': username.trim(), 'password': password},
      );
    } on FunctionException catch (e) {
      // 401 = بيانات خاطئة، وغيره خطأ شبكة أو خادم يظهر كفشل عام.
      if (e.status == 401 || e.status == 400) {
        throw const InvalidCredentialsException();
      }
      rethrow;
    }
    final data = response.data as Map<String, dynamic>;
    await _auth.setSession(data['refresh_token'] as String);
  }

  @override
  Future<void> sendRecoveryCode(ContactTargetModel target) =>
      // لا يكشف Supabase إن كان البريد مسجلاً، وهذا ما نريده.
      _auth.resetPasswordForEmail(_email(target));

  @override
  Future<void> verifyRecoveryCode(ContactTargetModel target, String code) =>
      _verify(target, code, OtpType.recovery);

  @override
  Future<void> resetPassword(String newPassword) =>
      _auth.updateUser(UserAttributes(password: newPassword));

  @override
  Future<void> register(RegistrationModel registration) async {
    final available = await _client.rpc<bool>(
      'username_available',
      params: {'p_username': registration.username},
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
