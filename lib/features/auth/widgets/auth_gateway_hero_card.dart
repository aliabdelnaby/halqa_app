import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// بطاقة الترحيب بتدرّج الهوية: أيقونة يد تلوّح، ثم العنوان والوصف بالأبيض.
class AuthGatewayHeroCard extends StatelessWidget {
  const AuthGatewayHeroCard({super.key});

  // دائرة الأيقونة في Figma (خاصة بهذه البطاقة).
  static const double _iconCircle = 56;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          Container(
            width: _iconCircle,
            height: _iconCircle,
            decoration: BoxDecoration(
              // دائرة بيضاء شفافة فوق التدرّج كما في التصميم.
              color: context.extraColors.onBrandGradient.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.waving_hand,
              size: AppSizes.iconLg,
              color: context.extraColors.turquoiseBright,
            ),
          ),
          Text(
            l10n.authGatewayTitle,
            textAlign: TextAlign.center,
            style: text.displayMedium?.copyWith(color: context.extraColors.onBrandGradient),
          ),
          Text(
            l10n.authGatewaySubtitle,
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(
              color: context.extraColors.onBrandGradient.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}
