import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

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
import '../features/home/view/home_screen.dart';
import '../features/matching/view/explore_screen.dart';
import '../features/matching/view/student_public_profile_screen.dart';
import '../features/onboarding/view/onboarding_screen.dart';
import '../features/onboarding/view/splash_screen.dart';
import '../features/profile/data/profile_repository.dart';
import '../features/profile/view/account_screen.dart';
import '../features/profile/viewmodel/account_cubit.dart';
import '../features/requests/view/exchange_request_screen.dart';
import '../features/requests/view/exchange_requests_screen.dart';
import '../features/sessions/view/sessions_screen.dart';
import '../features/settings/view/account_settings_screen.dart';
import '../shared/widgets/app_coming_soon_view.dart';
import 'app_routes.dart';
import 'main_shell.dart';

/// مسارات التطبيق.
abstract final class AppRouter {
  /// فرع تبويب بصفحته الرئيسية وصفحاته الفرعية إن وجدت.
  static StatefulShellBranch _tab(
    String path,
    Widget screen, {
    List<RouteBase> routes = const [],
  }) => StatefulShellBranch(
    routes: [
      GoRoute(path: path, builder: (context, state) => screen, routes: routes),
    ],
  );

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
      // التبويبات الخمسة. حساب الطالب يُحمّل مرة واحدة فوقها كلها.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => BlocProvider(
          create: (context) =>
              AccountCubit(context.read<ProfileRepository>())..load(),
          child: MainShell(navigationShell: shell),
        ),
        branches: [
          _tab(AppRoutes.home, const HomeScreen()),
          // TODO(tabs): مهاراتي وإنجازاتي لم تُبنَ بعد.
          _tab(AppRoutes.skills, const AppComingSoonView()),
          _tab(
            AppRoutes.matches,
            const ExploreScreen(),
            routes: [
              GoRoute(
                path: AppRoutes.studentProfilePattern,
                builder: (context, state) => StudentPublicProfileScreen(
                  studentId: state.pathParameters['id']!,
                ),
                routes: [
                  GoRoute(
                    path: AppRoutes.exchangeRequestPattern,
                    builder: (context, state) => ExchangeRequestScreen(
                      peerId: state.pathParameters['id']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          _tab(AppRoutes.achievements, const AppComingSoonView()),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.account,
                builder: (context, state) => const AccountScreen(),
                routes: [
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const AccountSettingsScreen(),
                  ),
                  GoRoute(
                    path: 'requests',
                    builder: (context, state) => const ExchangeRequestsScreen(),
                  ),
                  GoRoute(
                    path: 'sessions',
                    builder: (context, state) => const SessionsScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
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
