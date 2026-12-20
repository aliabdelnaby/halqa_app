import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/l10n_extension.dart';
import '../l10n/app_localizations.dart';
import '../shared/widgets/app_bottom_nav_bar.dart';
import '../shared/widgets/app_nav_destination.dart';

/// هيكل التبويبات الخمسة بعد الدخول، وشريط التنقل السفلي ثابت تحتها.
/// كل تبويب يحتفظ بمكانه عند التنقل بينها (indexedStack).
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  /// الضغط على التبويب الحالي يرجعه لأول صفحة فيه.
  void _select(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  /// عناصر الشريط بترتيب قواعد التصميم، والأوسط (التطابقات) دائرة مرفوعة.
  static List<AppNavDestination> destinations(AppLocalizations l10n) => [
    AppNavDestination(
      label: l10n.navHome,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
    ),
    AppNavDestination(
      label: l10n.navSkills,
      icon: Icons.psychology_outlined,
      selectedIcon: Icons.psychology,
    ),
    AppNavDestination(
      label: l10n.navMatches,
      icon: Icons.auto_awesome,
      selectedIcon: Icons.auto_awesome,
    ),
    AppNavDestination(
      label: l10n.navAchievements,
      icon: Icons.emoji_events_outlined,
      selectedIcon: Icons.emoji_events,
    ),
    AppNavDestination(
      label: l10n.navAccount,
      icon: Icons.person_outline,
      selectedIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        selectedIndex: navigationShell.currentIndex,
        onSelected: _select,
        destinations: destinations(l10n),
      ),
    );
  }
}
