import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// سطر طرف في البلاغ: التسمية («المُبلَّغ عنه» أو «المُبلِّغ») ثم اسم المستخدم
/// والاسم، و«حساب محذوف» إن لم يبقَ له اسم، ووسوم اختيارية تحته.
class AdminReportPartyRow extends StatelessWidget {
  const AdminReportPartyRow({
    super.key,
    required this.label,
    required this.username,
    this.name,
    this.chips = const [],
  });

  final String label;
  final String? username;
  final String? name;
  final List<Widget> chips;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final user = username;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        Text(
          label,
          style: text.labelMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
        if (user == null)
          Text(
            context.l10n.adminReportDeletedAccount,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          )
        else
          Text.rich(
            TextSpan(
              children: [
                // اسم المستخدم لاتيني فيُعرض من اليسار حتى في العربية.
                TextSpan(
                  text: '\u2066@$user\u2069',
                  style: text.titleSmall?.copyWith(color: colors.onSurface),
                ),
                if (name case final n?)
                  TextSpan(
                    text: ' • $n',
                    style: text.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        if (chips.isNotEmpty)
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: chips,
          ),
      ],
    );
  }
}
