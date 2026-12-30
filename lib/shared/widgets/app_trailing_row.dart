import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// صف بعنوان في البداية وعنصر في نهاية السطر (رابط «عرض الكل»، وسم، حالة).
/// العنصر يأخذ عرضه الطبيعي حتى [maxTrailingFraction] من السطر ويلتصق
/// بنهايته، والعنوان يأخذ الباقي. في Row بـ Expanded وFlexible يتقاسمان
/// السطر نصفين، فيلتف العنوان مبكراً ويقف العنصر في منتصف السطر.
/// جدول لا LayoutBuilder لأنه يعمل داخل IntrinsicHeight.
class AppTrailingRow extends StatelessWidget {
  const AppTrailingRow({
    super.key,
    required this.leading,
    this.trailing,
    this.maxTrailingFraction = 0.5,
    this.alignment = TableCellVerticalAlignment.middle,
    this.spacing = AppSpacing.sm,
  });

  final Widget leading;
  final Widget? trailing;
  final double maxTrailingFraction;
  final TableCellVerticalAlignment alignment;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    final end = trailing;
    if (end == null) return leading;
    return Table(
      columnWidths: {
        0: const FlexColumnWidth(),
        1: MinColumnWidth(
          const IntrinsicColumnWidth(),
          FractionColumnWidth(maxTrailingFraction),
        ),
      },
      defaultVerticalAlignment: alignment,
      children: [
        TableRow(
          children: [
            leading,
            Padding(
              padding: EdgeInsetsDirectional.only(start: spacing),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: end,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
