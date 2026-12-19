import '../features/auth/model/legal_document.dart';

/// أسماء المسارات في مكان واحد.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  /// بوابة الدخول: الاختيار بين تسجيل الدخول وإنشاء حساب.
  static const String authGateway = '/welcome';
  static const String login = '/login';

  /// خطوات استعادة الحساب بالترتيب.
  static const String recoverAccount = '/recover';
  static const String recoveryCode = '/recover/code';
  static const String resetPassword = '/recover/reset';
  static const String recoverySuccess = '/recover/success';

  /// خطوات إنشاء الحساب بالترتيب.
  static const String register = '/register';
  static const String registerCode = '/register/code';
  static const String registerVerified = '/register/verified';
  static const String registerProfile = '/register/profile';
  static const String registerConsents = '/register/consents';
  static const String registerSuccess = '/register/success';

  /// صفحة وثيقة قانونية، والجزء الأخير اسم الوثيقة (terms، privacy...).
  static const String legalDocumentPattern = '/legal/:document';
  static String legalDocument(LegalDocument document) =>
      '/legal/${document.name}';
}
