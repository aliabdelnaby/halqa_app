import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';

/// ألوان دائرة الأيقونة في أرقام المدير.
enum AdminStatTone { purple, teal, warning, error }

/// أيقونة داخل دائرة ملوّنة فاتحة، في بطاقات الأرقام.
class AdminStatIcon extends StatelessWidget {
  const AdminStatIcon({super.key, required this.icon, required this.tone});

  final IconData icon;
  final AdminStatTone tone;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final (background, foreground) = switch (tone) {
      AdminStatTone.purple => (extra.purpleSoft, colors.primary),
      AdminStatTone.teal => (extra.turquoiseSoft, colors.secondary),
      AdminStatTone.warning => (
        extra.warningContainer,
        extra.onWarningContainer,
      ),
      AdminStatTone.error => (colors.errorContainer, colors.error),
    };
    return Container(
      width: AppSizes.featureIconBox,
      height: AppSizes.featureIconBox,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      child: Icon(icon, size: AppSizes.iconMd, color: foreground),
    );
  }
}
