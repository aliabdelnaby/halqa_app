import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import 'splash_loading_dot.dart';

/// النقاط الثلاث أسفل شاشة البداية، كل نقطة بلونها من التصميم وتنبض بالتتابع.
class SplashDots extends StatefulWidget {
  const SplashDots({super.key});

  @override
  State<SplashDots> createState() => _SplashDotsState();
}

class _SplashDotsState extends State<SplashDots>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // الترتيب يتبع Directionality: في العربية البنفسجي على اليمين كما في التصميم.
    final dotColors = [
      colors.primary,
      colors.secondary,
      context.extraColors.turquoiseBright,
    ];
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.sm,
      children: [
        for (var i = 0; i < dotColors.length; i++)
          SplashLoadingDot(
            animation: _controller,
            // كل نقطة تبدأ نبضتها بعد التي قبلها بقليل.
            delay: i / dotColors.length,
            color: dotColors[i],
          ),
      ],
    );
  }
}
