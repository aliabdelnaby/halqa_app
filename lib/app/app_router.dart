import 'package:go_router/go_router.dart';

import '../features/auth/model/contact_target_model.dart';
import '../features/auth/model/legal_document.dart';
import '../features/auth/view/auth_gateway_screen.dart';
import '../features/auth/view/contact_verified_screen.dart';
import '../features/auth/view/legal_document_screen.dart';
import '../features/auth/view/login_screen.dart';
import '../features/auth/view/recover_account_screen.dart';
import '../features/auth/view/recovery_otp_screen.dart';
import '../features/auth/view/recovery_success_screen.dart';
import '../features/auth/view/register_otp_screen.dart';
import '../features/auth/view/register_screen.dart';
import '../features/auth/view/registration_success_screen.dart';
import '../features/auth/view/reset_password_screen.dart';
import '../features/auth/view/student_profile_screen.dart';
import '../features/auth/view/terms_consents_screen.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/view/splash_screen.dart';
import 'app_routes.dart';

/// مسارات التطبيق.
abstract final class AppRouter {
  static LegalDocument? _legalDocument(GoRouterState state) =>
      LegalDocument.values.asNameMap()[state.pathParameters['document']];

  /// راوتر جديد لكل نسخة من التطبيق، حتى لا تبقى حالة التنقل بين الاختبارات.
  static GoRouter create() => GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.authGateway,
        builder: (context, state) => const AuthGatewayScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.recoverAccount,
        builder: (context, state) => const RecoverAccountScreen(),
      ),
      GoRoute(
        path: AppRoutes.recoveryCode,
        // الوجهة تأتي من صفحة الاستعادة؛ إن غابت (رابط مباشر) نرجع لاختيار الوسيلة.
        redirect: (context, state) =>
            state.extra is ContactTargetModel ? null : AppRoutes.recoverAccount,
        builder: (context, state) =>
            RecoveryOtpScreen(target: state.extra! as ContactTargetModel),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.recoverySuccess,
        builder: (context, state) => const RecoverySuccessScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerCode,
        // الوجهة تأتي من نموذج التسجيل؛ إن غابت (رابط مباشر) نرجع إليه.
        redirect: (context, state) =>
            state.extra is ContactTargetModel ? null : AppRoutes.register,
        builder: (context, state) =>
            RegisterOtpScreen(target: state.extra! as ContactTargetModel),
      ),
      GoRoute(
        path: AppRoutes.registerVerified,
        builder: (context, state) => const ContactVerifiedScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerProfile,
        builder: (context, state) => const StudentProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerConsents,
        builder: (context, state) => const TermsConsentsScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerSuccess,
        builder: (context, state) => const RegistrationSuccessScreen(),
      ),
      GoRoute(
        path: AppRoutes.legalDocumentPattern,
        // اسم وثيقة غير معروف يعود للبوابة.
        redirect: (context, state) =>
            _legalDocument(state) == null ? AppRoutes.authGateway : null,
        builder: (context, state) =>
            LegalDocumentScreen(document: _legalDocument(state)!),
      ),
    ],
  );
}
