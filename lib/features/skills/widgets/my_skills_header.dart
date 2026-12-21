import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';

/// عنوان «مهاراتي» وشرحه، وزر «إضافة» الصغير في نهاية الصف.
class MySkillsHeader extends StatelessWidget {
  const MySkillsHeader({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Row(
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.navSkills,
                style: text.headlineMedium?.copyWith(color: colors.onSurface),
              ),
              Text(
                l10n.mySkillsSubtitle,
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ],
          ),
        ),
        AppPrimaryButton(
          label: l10n.mySkillsAdd,
          leadingIcon: Icons.add,
          expanded: false,
          onPressed: onAdd,
        ),
      ],
    );
  }
}
