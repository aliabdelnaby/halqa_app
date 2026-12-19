import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// بطاقة بتدرّج الهوية تطمئن الطالب أن الدخول لا يحتاج جوالاً ولا بريداً.
class LoginSecurityCard extends StatelessWidget {
  const LoginSecurityCard({super.key});

  // مربع الأيقونة في التصميم (خاص بهذه البطاقة).
  static const double _iconBox = 44;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = colors.onPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Row(
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: _iconBox,
            height: _iconBox,
            decoration: BoxDecoration(
              // مربع أبيض شفاف فوق التدرّج كما في التصميم.
              color: onCard.withValues(alpha: 0.2),
              borderRadius: AppRadius.inputAll,
            ),
            child: Icon(
              Icons.verified_user,
              size: AppSizes.iconLg,
              color: context.extraColors.turquoiseBright,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  l10n.loginSecureTitle,
                  style: text.titleLarge?.copyWith(color: onCard),
                ),
                Text(
                  l10n.loginSecureBody,
                  style: text.bodySmall?.copyWith(
                    color: onCard.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
