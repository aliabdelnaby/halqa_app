import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/app_routes.dart';
import 'package:halqa_app/app/suspension_guard.dart';
import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/auth/data/auth_repository.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/model/auth_session_status.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

/// مصادقة يغيّر الاختبار حالتها كأن المدير أوقف الحساب أثناء الاستخدام.
class _FakeAuth extends MockAuthRepository {
  _FakeAuth() : super(delay: Duration.zero);

  AuthSessionStatus status = AuthSessionStatus.signedIn;
  int checks = 0;

  @override
  Future<AuthSessionStatus> sessionStatus() async {
    checks++;
    return status;
  }
}

const _home = 'home';
const _login = 'login';
const _message = 'تم إيقاف هذا الحساب لمخالفة قواعد المنصة.';

Future<_FakeAuth> _pump(WidgetTester tester) async {
  final auth = _FakeAuth();
  await tester.pumpWidget(
    RepositoryProvider<AuthRepository>.value(
      value: auth,
      child: MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: GoRouter(
          initialLocation: AppRoutes.home,
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (_, _) => const Scaffold(
                body: SuspensionGuard(child: Text(_home)),
              ),
            ),
            GoRoute(
              path: AppRoutes.login,
              builder: (_, _) => const Scaffold(body: Text(_login)),
            ),
          ],
        ),
      ),
    ),
  );
  return auth;
}

void _resume(WidgetTester tester) {
  for (final state in [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
}

void main() {
  testWidgets('الحساب السليم يبقى في مكانه مع الفحص الدوري', (tester) async {
    final auth = await _pump(tester);

    await tester.pump(SuspensionGuard.interval);
    await tester.pumpAndSettle();

    expect(auth.checks, 1);
    expect(find.text(_home), findsOneWidget);
  });

  testWidgets('الإيقاف أثناء الاستخدام يُخرج للدخول برسالة', (tester) async {
    final auth = await _pump(tester);

    auth.status = AuthSessionStatus.suspended;
    await tester.pump(SuspensionGuard.interval);
    await tester.pumpAndSettle();

    expect(find.text(_login), findsOneWidget);
    expect(find.text(_message), findsOneWidget);
  });

  testWidgets('الرجوع من الخلفية يفحص فوراً', (tester) async {
    final auth = await _pump(tester);

    auth.status = AuthSessionStatus.suspended;
    _resume(tester);
    await tester.pumpAndSettle();

    expect(find.text(_login), findsOneWidget);
  });

  testWidgets('الوهمي (بلا جلسة) لا يُخرج أحداً', (tester) async {
    final auth = await _pump(tester);

    auth.status = AuthSessionStatus.signedOut;
    await tester.pump(SuspensionGuard.interval);
    await tester.pumpAndSettle();

    expect(find.text(_home), findsOneWidget);
  });
}
