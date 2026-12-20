import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_sizes.dart';

/// مربع أيقونة بزاوية، بنفسجي فاتح أو تركوازي فاتح (بطاقات المجالات والمهارات).
class AppFeatureIconBox extends StatelessWidget {
  const AppFeatureIconBox({super.key, required this.icon, this.teal = false});

  final IconData icon;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    return Container(
      width: AppSizes.featureIconBox,
      height: AppSizes.featureIconBox,
      decoration: BoxDecoration(
        color: teal ? extra.turquoiseSoft : extra.purpleSoft,
        borderRadius: AppRadius.buttonAll,
      ),
      child: Icon(
        icon,
        size: AppSizes.iconMd,
        color: teal ? colors.secondary : colors.primary,
      ),
    );
  }
}
