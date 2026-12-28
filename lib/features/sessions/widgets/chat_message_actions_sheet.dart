import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';

/// إجراء على رسالة بالضغط المطوّل.
enum ChatMessageAction { copy, report }

/// لوحة «نسخ» (للنص) و«إبلاغ عن الرسالة» (لرسائل الزميل).
Future<ChatMessageAction?> showChatMessageActionsSheet(
  BuildContext context, {
  required bool canCopy,
  required bool canReport,
}) => showModalBottomSheet<ChatMessageAction>(
  context: context,
  showDragHandle: true,
  builder: (context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final margin = context.pageMargin;
    return SafeArea(
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          margin,
          0,
          margin,
          AppSpacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            if (canCopy)
              AppMenuTile(
                icon: Icons.copy,
                title: l10n.sessionChatCopy,
                iconBoxColor: colors.surfaceContainer,
                onTap: () => Navigator.pop(context, ChatMessageAction.copy),
              ),
            if (canReport)
              AppMenuTile(
                icon: Icons.outlined_flag,
                title: l10n.sessionChatReportMessage,
                iconColor: colors.error,
                iconBoxColor: colors.errorContainer,
                borderColor: colors.error,
                onTap: () => Navigator.pop(context, ChatMessageAction.report),
              ),
          ],
        ),
      ),
    );
  },
);
