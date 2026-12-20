import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';
import '../../core/theme/app_sizes.dart';

/// رمز الشعار (الأسهم) بلا صندوق، ملوّناً بتدرّج الهوية (رأس صفحة الاكتشاف).
class AppGradientLogoMark extends StatelessWidget {
  const AppGradientLogoMark({super.key, this.size = AppSizes.logoBadge});

  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: ShaderMask(
        // الرمز أبيض في الملف، فيأخذ لون التدرّج كما هو (srcIn).
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => LinearGradient(
          // اتجاه ثابت في اللغتين لأنه جزء من الشعار.
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [colors.primary, colors.secondary],
        ).createShader(bounds),
        child: SvgPicture.asset(AppAssets.logoMark, width: size, height: size),
      ),
    );
  }
}
