import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';

/// شعار شاشة البداية: مربع 128×128 بزاوية 24 وتدرّج الهوية، وفوقه رمز الأسهم.
class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  static const double _size = 128;
  static const double _radius = AppRadius.card;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: _size,
      height: _size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: AppShadows.xl(colors.shadow),
        // نفس تدرّج الـ SVG: من أعلى اليمين إلى أسفل اليسار (ثابت في اللغتين).
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            colors.primary,
            colors.secondary,
            context.extraColors.turquoiseBright,
          ],
        ),
      ),
      child: SvgPicture.asset(AppAssets.logoMark, width: _size, height: _size),
    );
  }
}
