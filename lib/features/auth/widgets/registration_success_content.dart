import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';

/// محتوى نجاح التسجيل: الدائرة المتدرجة، والعنوان والترحيب، وبطاقة ما تم.
class RegistrationSuccessContent extends StatelessWidget {
  const RegistrationSuccessContent({super.key});

  // الدائرة وهالتها في التصميم.
  static const double _halo = 112;
  static const double _circle = 80;
  static const double _itemIcon = 40;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: _halo,
            height: _halo,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: extra.turquoiseSoft,
              shape: BoxShape.circle,
            ),
            child: Container(
              width: _circle,
              height: _circle,
              decoration: BoxDecoration(
                gradient: extra.brandGradient,
                shape: BoxShape.circle,
                boxShadow: AppShadows.md(colors.shadow),
              ),
              child: Icon(
                Icons.check_circle,
                size: AppSizes.iconLg,
                color: context.extraColors.onBrandGradient,
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xxl),
        Text(
          l10n.registrationSuccessTitle,
          textAlign: TextAlign.center,
          style: text.displayMedium?.copyWith(color: colors.onSurface),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.registrationWelcome,
          textAlign: TextAlign.center,
          style: text.headlineSmall?.copyWith(color: colors.secondary),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.registrationSuccessBody,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.xl),
        AppCard(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            children: [
              _item(context, Icons.task_alt, l10n.registrationAccountCreated),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                child: Divider(height: 1),
              ),
              _item(
                context,
                Icons.verified_user,
                l10n.registrationConsentsSaved,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _item(BuildContext context, IconData icon, String label) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    return Row(
      spacing: AppSpacing.md,
      children: [
        Container(
          width: _itemIcon,
          height: _itemIcon,
          decoration: BoxDecoration(
            color: extra.successContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: AppSizes.iconMd,
            color: extra.onSuccessContainer,
          ),
        ),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: colors.onSurface),
          ),
        ),
      ],
    );
  }
}
