import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/utils/l10n_extension.dart';

/// محتوى مؤقت لتبويب لم يُبنَ بعد (مهاراتي، التطابقات، إنجازاتي).
// TODO(tabs): يُستبدل بكل شاشة عند بنائها.
class AppComingSoonView extends StatelessWidget {
  const AppComingSoonView({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(context.pageMargin),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpacing.md,
            children: [
              Icon(
                Icons.construction,
                size: AppSizes.iconLg,
                color: colors.secondary,
              ),
              Text(
                context.l10n.comingSoon,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(color: colors.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
