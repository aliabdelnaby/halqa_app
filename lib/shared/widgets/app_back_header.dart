import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import 'app_back_button.dart';
import 'app_brand_header.dart';

/// رأس الصفحات الفرعية: زر الرجوع في البداية، والهوية في المنتصف.
class AppBackHeader extends StatelessWidget {
  const AppBackHeader({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.sm,
      children: [
        AppBackButton(onPressed: onBack),
        const Expanded(child: Center(child: AppBrandHeader())),
        // مساحة مقابلة لزر الرجوع حتى تبقى الهوية في المنتصف تماماً.
        const SizedBox(width: AppSizes.backButton),
      ],
    );
  }
}
