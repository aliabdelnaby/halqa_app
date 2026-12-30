import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:halqa_app/app/app_routes.dart';
import 'package:halqa_app/core/theme/app_theme.dart';
import 'package:halqa_app/features/auth/data/auth_repository.dart';
import 'package:halqa_app/features/auth/data/mock_auth_repository.dart';
import 'package:halqa_app/features/auth/model/contact_target_model.dart';
import 'package:halqa_app/features/auth/view/login_screen.dart';
import 'package:halqa_app/l10n/app_localizations.dart';

/// مصادقة تجريبية تسجّل ما وصلها وترفض بيانات معيّنة، وتقبل الباقي كالوهمية.
class _FakeAuth extends MockAuthRepository {
  _FakeAuth() : super(delay: Duration.zero);

  String? lastIdentifier;

  @override
  Future<void> signIn({required String identifier, required String password}) {
    lastIdentifier = identifier;
    if (password == 'wrong') throw const InvalidCredentialsException();
    if (password == 'unconfirmed') {
      // بالبريد يُعرف الهدف فيُرسل إليه الرمز، وباسم المستخدم لا.
      throw EmailNotConfirmedException(
        target: identifier.contains('@')
            ? ContactTargetModel(
                channel: ContactChannel.email,
                destination: identifier,
              )
            : null,
      );
    }
    return Future.value();
  }
}

const _home = 'home';
const _code = 'code';

Future<_FakeAuth> _pumpLogin(WidgetTester tester) async {
  // مقاس هاتف حتى يظهر النموذج كاملاً دون تمرير.
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final auth = _FakeAuth();
  await tester.pumpWidget(
    RepositoryProvider<AuthRepository>.value(
      value: auth,
      child: MaterialApp.router(
        theme: AppTheme.light(),
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        // الرئيسية هنا علامة فقط، لنتأكد أن الدخول الناجح ينتقل إليها.
        routerConfig: GoRouter(
          initialLocation: AppRoutes.login,
          routes: [
            GoRoute(
              path: AppRoutes.login,
              builder: (_, _) => const LoginScreen(),
            ),
            GoRoute(path: AppRoutes.home, builder: (_, _) => const Text(_home)),
            GoRoute(
              path: AppRoutes.registerCode,
              builder: (_, _) => const Text(_code),
            ),
          ],
        ),
      ),
    ),
  );
  return auth;
}

Future<void> _fillAndSubmit(
  WidgetTester tester,
  String username,
  String password,
) async {
  await tester.enterText(find.byType(TextFormField).first, username);
  await tester.enterText(find.byType(TextFormField).last, password);
  await tester.tap(find.byIcon(Icons.login));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('الحقول الفارغة تُظهر الأخطاء ولا تُرسل', (tester) async {
    final auth = await _pumpLogin(tester);

    await tester.tap(find.byIcon(Icons.login));
    await tester.pump();

    expect(find.text('أدخل اسم المستخدم أو البريد الإلكتروني'), findsOneWidget);
    expect(find.text('كلمة المرور مطلوبة'), findsOneWidget);
    expect(auth.lastIdentifier, isNull);
  });

  testWidgets('زر العين يُظهر كلمة المرور ويخفيها', (tester) async {
    await _pumpLogin(tester);
    bool obscured() =>
        tester.widget<EditableText>(find.byType(EditableText).last).obscureText;

    expect(obscured(), isTrue);
    await tester.tap(find.byIcon(Icons.visibility_outlined));
    await tester.pump();
    expect(obscured(), isFalse);
  });

  testWidgets('دخول ناجح يرسل الاسم بلا مسافات وينتقل للرئيسية', (
    tester,
  ) async {
    final auth = await _pumpLogin(tester);

    await _fillAndSubmit(tester, '  ali  ', 'secret');

    expect(auth.lastIdentifier, 'ali');
    expect(find.text(_home), findsOneWidget);
  });

  testWidgets('البريد يُقبل في الخانة نفسها', (tester) async {
    final auth = await _pumpLogin(tester);

    await _fillAndSubmit(tester, ' ali@example.com ', 'secret');

    expect(auth.lastIdentifier, 'ali@example.com');
    expect(find.text(_home), findsOneWidget);
  });

  testWidgets('بيانات خاطئة تُظهر رسالة الخطأ', (tester) async {
    await _pumpLogin(tester);

    await _fillAndSubmit(tester, 'ali', 'wrong');

    expect(find.text('بيانات الدخول أو كلمة المرور غير صحيحة'), findsOneWidget);
  });

  testWidgets('البريد غير المؤكد يفتح صفحة الرمز ليكمل التسجيل', (
    tester,
  ) async {
    await _pumpLogin(tester);

    await _fillAndSubmit(tester, 'ali@example.com', 'unconfirmed');

    expect(find.text(_code), findsOneWidget);
  });

  testWidgets('اسم مستخدم ببريد غير مؤكد يطلب الدخول بالبريد', (tester) async {
    await _pumpLogin(tester);

    await _fillAndSubmit(tester, 'ali', 'unconfirmed');

    expect(find.text(_code), findsNothing);
    expect(
      find.text(
        'لم يتم تأكيد بريدك بعد. ادخل ببريدك الإلكتروني لتصلك رسالة الرمز.',
      ),
      findsOneWidget,
    );
  });
}
