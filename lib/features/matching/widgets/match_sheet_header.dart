import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';

/// عنوان لوحة سفلية في التطابقات، وفي نهايته زر (إغلاق أو إعادة ضبط).
class MatchSheetHeader extends StatelessWidget {
  const MatchSheetHeader({
    super.key,
    required this.title,
    required this.trailing,
  });

  final String title;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: colors.onSurface),
          ),
        ),
        trailing,
      ],
    );
  }
}
