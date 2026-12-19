import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// نقطة واحدة بلونها الكامل كما في التصميم، تكبر قليلاً ثم تعود في دورها.
class SplashLoadingDot extends StatelessWidget {
  const SplashLoadingDot({
    super.key,
    required this.animation,
    required this.delay,
    required this.color,
  });

  // قطر النقطة في Figma قبل النبض (خاص بشاشة البداية).
  static const double _size = 10;

  final Animation<double> animation;

  /// إزاحة بداية النبضة داخل الدورة (من 0 إلى 1).
  final double delay;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        // موجة: 0 في الراحة (الحجم الأصلي من التصميم) و1 في قمة النبضة.
        final t = (animation.value - delay) % 1.0;
        final wave = math.max(0.0, math.sin(t * 2 * math.pi));
        return Transform.scale(scale: 1 + 0.4 * wave, child: child);
      },
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: const SizedBox.square(dimension: _size),
      ),
    );
  }
}
