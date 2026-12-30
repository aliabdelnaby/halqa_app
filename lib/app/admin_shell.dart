import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/l10n_extension.dart';
import '../l10n/app_localizations.dart';
import '../shared/widgets/app_bottom_nav_bar.dart';
import '../shared/widgets/app_nav_destination.dart';

/// هيكل واجهة المدير: أربعة تبويبات بشريط التنقل نفسه بلا دائرة وسطى. كل
/// تبويب يحتفظ بمكانه عند التنقل بينها.
class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _select(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  static List<AppNavDestination> destinations(AppLocalizations l10n) => [
    AppNavDestination(
      label: l10n.adminNavHome,
      icon: Icons.space_dashboard_outlined,
      selectedIcon: Icons.space_dashboard,
    ),
    AppNavDestination(
      label: l10n.adminNavStudents,
      icon: Icons.groups_outlined,
      selectedIcon: Icons.groups,
    ),
    AppNavDestination(
      label: l10n.adminNavReports,
      icon: Icons.flag_outlined,
      selectedIcon: Icons.flag,
    ),
    AppNavDestination(
      label: l10n.adminNavSettings,
      icon: Icons.tune_outlined,
      selectedIcon: Icons.tune,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        raisedCenter: false,
        selectedIndex: navigationShell.currentIndex,
        onSelected: _select,
        destinations: destinations(context.l10n),
      ),
    );
  }
}
