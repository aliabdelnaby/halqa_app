import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// بطاقة قسم في الإعدادات: أيقونة اختيارية وعنوان، ووسم اختياري في النهاية.
class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({
    super.key,
    required this.title,
    required this.children,
    this.icon,
    this.iconColor,
    this.trailing,
  });

  final String title;
  final IconData? icon;
  final Color? iconColor;
  final Widget? trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              if (icon case final i?)
                Icon(
                  i,
                  size: AppSizes.iconMd,
                  color: iconColor ?? colors.primary,
                ),
              // الوسم يلتصق بنهاية السطر بدل منتصفه.
              Expanded(
                child: AppTrailingRow(
                  leading: Text(
                    title,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: colors.onSurface),
                  ),
                  trailing: trailing,
                ),
              ),
            ],
          ),
          ...children,
        ],
      ),
    );
  }
}
