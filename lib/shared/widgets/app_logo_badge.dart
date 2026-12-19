import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';

/// شارة الشعار الصغيرة في رؤوس الصفحات: مربع بتدرّج الهوية وفوقه رمز الأسهم.
class AppLogoBadge extends StatelessWidget {
  const AppLogoBadge({super.key, this.size = AppSizes.logoBadge});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: AppRadius.buttonAll,
        // اتجاه ثابت في اللغتين لأنه جزء من الشعار، لا من التخطيط.
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [colors.primary, colors.secondary],
        ),
      ),
      // الرمز مرسوم داخل لوحة بحجم الشارة نفسها، فيكفي أن نعطيه المقاس ذاته.
      child: SvgPicture.asset(AppAssets.logoMark, width: size, height: size),
    );
  }
}
