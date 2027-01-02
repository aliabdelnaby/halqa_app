import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_brand_header.dart';
import '../../../shared/widgets/app_pill_button.dart';
import '../../settings/widgets/language_switch_button.dart';
import '../../settings/widgets/theme_switch_button.dart';

/// رأس صفحات الترحيب: الشعار والاسم في البداية، ثم أزرار المظهر واللغة
/// و«تخطي» في النهاية.
class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key, required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.sm,
      children: [
        // Expanded حتى يتقلّص الاسم في الشاشات الضيقة ولا يدفع الأزرار.
        const Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppBrandHeader(),
          ),
        ),
        const ThemeSwitchButton(),
        const LanguageSwitchButton(),
        AppPillButton(label: context.l10n.onboardingSkip, onPressed: onSkip),
      ],
    );
  }
}
