import 'package:go_router/go_router.dart';

import '../features/settings/view/settings_preview_screen.dart';

/// مسارات التطبيق. حالياً مسار واحد لصفحة التجربة المؤقتة.
abstract final class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SettingsPreviewScreen(),
      ),
    ],
  );
}
