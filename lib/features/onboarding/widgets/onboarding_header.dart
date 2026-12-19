import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_logo_badge.dart';
import 'onboarding_skip_button.dart';

/// رأس صفحات الترحيب: الشعار والاسم في البداية، وزر «تخطي» في النهاية.
class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key, required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      spacing: AppSpacing.sm,
      children: [
        const AppLogoBadge(),
        // Expanded حتى يتقلّص الاسم في الشاشات الضيقة ولا يدفع زر «تخطي».
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                l10n.appTitle,
                style: AppTextStyles.brandWordmark.copyWith(
                  color: colors.primary,
                ),
              ),
              Text(
                l10n.brandSubtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.ltr,
                style: text.labelLarge?.copyWith(color: colors.secondary),
              ),
            ],
          ),
        ),
        OnboardingSkipButton(onPressed: onSkip),
      ],
    );
  }
}
