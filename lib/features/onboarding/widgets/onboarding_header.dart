import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_brand_header.dart';
import 'onboarding_skip_button.dart';

/// رأس صفحات الترحيب: الشعار والاسم في البداية، وزر «تخطي» في النهاية.
class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key, required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.sm,
      children: [
        // Expanded حتى يتقلّص الاسم في الشاشات الضيقة ولا يدفع زر «تخطي».
        const Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppBrandHeader(),
          ),
        ),
        OnboardingSkipButton(onPressed: onSkip),
      ],
    );
  }
}
