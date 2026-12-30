import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import 'app_nav_bar_item.dart';
import 'app_nav_center_button.dart';
import 'app_nav_destination.dart';

/// شريط التنقل السفلي: خمسة عناصر، والأوسط دائرة مرفوعة بتدرّج الهوية.
/// الترتيب يتبع اتجاه اللغة تلقائياً (الأول على اليمين في العربية).
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    this.raisedCenter = true,
  });

  final List<AppNavDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  /// الدائرة الوسطى المرفوعة (تبويبات الطالب)، وبدونها عناصر متساوية
  /// (واجهة المدير).
  final bool raisedCenter;

  /// -1 بلا دائرة وسطى فتظهر كل الأيقونات.
  int get _centerIndex => raisedCenter ? destinations.length ~/ 2 : -1;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final barColor = colors.surfaceContainerLowest;
    // شريط أزرار النظام تحته بلون الشريط نفسه، وبلا الطبقة الرمادية التي
    // يضيفها أندرويد فوق التطبيقات الممتدة حتى الحافة.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: barColor,
        systemNavigationBarDividerColor: barColor,
        systemNavigationBarContrastEnforced: false,
        systemNavigationBarIconBrightness:
            ThemeData.estimateBrightnessForColor(barColor) == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
      ),
      child: _bar(colors, barColor),
    );
  }

  Widget _bar(ColorScheme colors, Color barColor) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: barColor,
        border: Border(top: BorderSide(color: colors.surfaceContainerHigh)),
        boxShadow: AppShadows.lg(colors.shadow),
      ),
      child: SafeArea(
        top: false,
        // heightFactor: 1 حتى يأخذ الشريط ارتفاع محتواه فقط، لا ارتفاع الشاشة
        // الذي يعطيه Scaffold لهذا المكان كحد أقصى.
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: AppSizes.bottomNavHeight,
              maxWidth: AppBreakpoints.narrowContent,
            ),
            // الدائرة تخرج فوق الشريط، فلا نقصّ ما يتجاوز حدوده.
            child: Stack(
              clipBehavior: Clip.none,
              // العناصر ملتصقة بأسفل الشريط، والدائرة في المنتصف أفقياً.
              alignment: Alignment.bottomCenter,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < destinations.length; i++)
                      Expanded(
                        child: AppNavBarItem(
                          destination: destinations[i],
                          selected: i == selectedIndex,
                          onTap: () => onSelected(i),
                          showIcon: i != _centerIndex,
                        ),
                      ),
                  ],
                ),
                if (raisedCenter)
                  PositionedDirectional(
                    top: -AppSizes.navCenterLift,
                    child: AppNavCenterButton(
                      icon: destinations[_centerIndex].icon,
                      onTap: () => onSelected(_centerIndex),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
