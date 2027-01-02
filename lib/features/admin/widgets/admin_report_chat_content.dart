import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../sessions/model/chat_message_model.dart';
import '../viewmodel/admin_report_chat_state.dart';
import 'admin_chat_legend.dart';
import 'admin_chat_messages.dart';
import 'admin_chat_session_pills.dart';
import 'admin_empty_card.dart';

/// محادثة البلاغ: مفتاح الطرفين، واختيار الجلسة إن تعددت ومهارتاها وموعدها،
/// ثم رسائلها. بلا جلسات بطاقة «لا توجد محادثات بينهما».
class AdminReportChatContent extends StatelessWidget {
  const AdminReportChatContent({
    super.key,
    required this.state,
    required this.onSelect,
    required this.onOpenFile,
    required this.onLoadMore,
    required this.onRetryMore,
  });

  final AdminReportChatState state;
  final ValueChanged<String> onSelect;
  final ValueChanged<ChatAttachmentModel> onOpenFile;
  final VoidCallback onLoadMore;
  final VoidCallback onRetryMore;

  @override
  Widget build(BuildContext context) {
    final chats = state.chats!;
    if (chats.sessions.isEmpty) {
      return ListView(
        padding: EdgeInsets.all(context.pageMargin),
        children: [
          AdminEmptyCard(
            icon: Icons.forum_outlined,
            title: context.l10n.adminReportNoChats,
          ),
        ],
      );
    }
    final session = chats.sessions.firstWhere(
      (s) => s.id == state.selectedId,
      orElse: () => chats.sessions.first,
    );
    final muted = Theme.of(context).textTheme.bodySmall
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    final header = AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          AdminChatLegend(chats: chats),
          if (chats.sessions.length > 1)
            AdminChatSessionPills(
              sessions: chats.sessions,
              selectedId: state.selectedId,
              onSelected: onSelect,
            ),
          Text(
            '${session.firstSkill} ↔ ${session.secondSkill} · '
            '${context.longDate(session.startsAt)}',
            style: muted,
          ),
        ],
      ),
    );
    return AdminChatMessages(
      header: header,
      state: state,
      onOpenFile: onOpenFile,
      onLoadMore: onLoadMore,
      onRetryMore: onRetryMore,
    );
  }
}
