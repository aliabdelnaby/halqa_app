import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/admin_report_chats_model.dart';

/// مفتاح ألوان محادثة البلاغ: فقاعات صاحب البلاغ بالأساسي، والمُبلَّغ عنه
/// بيضاء بحدود، ثم تنبيه «للقراءة فقط».
class AdminChatLegend extends StatelessWidget {
  const AdminChatLegend({super.key, required this.chats});

  final AdminReportChatsModel chats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final muted = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: colors.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.xs,
      children: [
        _row(
          context,
          filled: true,
          username: chats.reporterUsername,
          role: l10n.adminChatReporter,
        ),
        _row(
          context,
          filled: false,
          username: chats.reportedUsername,
          role: l10n.adminChatReported,
        ),
        Text(l10n.adminChatReadOnly, style: muted),
      ],
    );
  }

  Widget _row(
    BuildContext context, {
    required bool filled,
    required String? username,
    required String role,
  }) {
    final colors = Theme.of(context).colorScheme;
    final name = username == null
        ? context.l10n.adminReportDeletedAccount
        : '@$username';
    return Row(
      spacing: AppSpacing.sm,
      children: [
        Container(
          width: AppSizes.badgeDot,
          height: AppSizes.badgeDot,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: filled ? colors.primary : colors.surfaceContainerLowest,
            border: filled ? null : Border.all(color: colors.outline),
          ),
        ),
        Expanded(
          child: Text(
            '$name · $role',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
