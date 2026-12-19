import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// نقاط الصفحات: النشطة كبسولة تركوازية أعرض، والباقي دوائر رمادية.
/// الترتيب يتبع اتجاه اللغة، فالصفحة الأولى على اليمين في العربية.
class OnboardingPageDots extends StatelessWidget {
  const OnboardingPageDots({
    super.key,
    required this.count,
    required this.current,
  });

  // مقاسات النقاط في Figma (خاصة بالترحيب).
  static const double _dot = 10;
  static const double _activeWidth = 32;
  static const double _rowHeight = 14;

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SizedBox(
      height: _rowHeight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.sm,
        children: [
          for (var i = 0; i < count; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: i == current ? _activeWidth : _dot,
              height: _dot,
              decoration: BoxDecoration(
                color: i == current ? colors.secondary : colors.outlineVariant,
                borderRadius: AppRadius.pillAll,
              ),
            ),
        ],
      ),
    );
  }
}
