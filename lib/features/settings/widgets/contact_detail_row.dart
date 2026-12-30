import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_trailing_row.dart';

/// سطر تسمية وقيمتها متقابلين داخل بطاقة وسيلة التواصل.
class ContactDetailRow extends StatelessWidget {
  const ContactDetailRow({
    super.key,
    required this.label,
    required this.value,
    required this.valueStyle,
    this.valueDirection,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;

  /// الرقم الدولي يُقرأ من اليسار في اللغتين.
  final TextDirection? valueDirection;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: AppTrailingRow(
            alignment: TableCellVerticalAlignment.top,
            leading: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
            trailing: Text(
              value,
              textAlign: TextAlign.end,
              textDirection: valueDirection,
              style: valueStyle,
            ),
          ),
        ),
      ],
    );
  }
}
