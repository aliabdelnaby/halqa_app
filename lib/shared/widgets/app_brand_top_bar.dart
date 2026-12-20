import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';
import 'app_brand_header.dart';
import 'app_constrained_content.dart';

/// الشريط العلوي للتبويبات: الهوية في البداية، وأزرار في النهاية.
class AppBrandTopBar extends StatelessWidget {
  const AppBrandTopBar({super.key, this.actions = const []});

  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        bottom: false,
        child: AppConstrainedContent(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.appBarHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.pageMargin,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: AppBrandHeader(
                        subtitle: context.l10n.brandTagline,
                      ),
                    ),
                  ),
                  ...actions,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
