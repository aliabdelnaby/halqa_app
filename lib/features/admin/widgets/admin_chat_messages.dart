import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_load_more_footer.dart';
import '../../../shared/widgets/app_load_more_listener.dart';
import '../../sessions/model/chat_message_model.dart';
import '../../sessions/widgets/chat_message_bubble.dart';
import '../../sessions/widgets/chat_pill_label.dart';
import '../viewmodel/admin_report_chat_state.dart';

/// رسائل الجلسة المختارة تحت [header]، مع فاصل لكل يوم واسم المرسل عند
/// تغيّره. القائمة تبدأ من الأعلى لأن المدير يقرأ المحادثة من أولها، والرسائل
/// التالية تُحمَّل قرب آخرها ([onLoadMore]).
class AdminChatMessages extends StatelessWidget {
  const AdminChatMessages({
    super.key,
    required this.header,
    required this.state,
    required this.onOpenFile,
    required this.onLoadMore,
    required this.onRetryMore,
  });

  final Widget header;
  final AdminReportChatState state;
  final ValueChanged<ChatAttachmentModel> onOpenFile;
  final VoidCallback onLoadMore;
  final VoidCallback onRetryMore;

  String _name(BuildContext context, ChatMessageModel message) {
    final chats = state.chats;
    final username = message.isMine
        ? chats?.reporterUsername
        : chats?.reportedUsername;
    return username == null
        ? context.l10n.adminReportDeletedAccount
        : '@$username';
  }

  /// العناصر بترتيب القراءة من الأعلى.
  List<Widget> _items(BuildContext context) {
    final muted = Theme.of(context).textTheme.labelMedium
        ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant);
    final items = <Widget>[header];
    switch (state.messagesStatus) {
      case LoadStatus.loading:
        items.add(const Center(child: CircularProgressIndicator()));
      case LoadStatus.failure:
        items.add(
          ChatPillLabel(system: true, text: context.l10n.adminChatLoadFailed),
        );
      case LoadStatus.success:
        String? lastDay;
        ChatSender? lastSender;
        for (final message in state.messages) {
          final day =
              '${context.weekday(message.sentAt)} '
              '${context.dayMonth(message.sentAt)}';
          if (day != lastDay) {
            items.add(ChatPillLabel(text: day));
            lastSender = null;
          }
          lastDay = day;
          if (message.kind == ChatMessageKind.screenshot) {
            items.add(
              ChatPillLabel(
                key: ValueKey(message.id),
                system: true,
                text: context.l10n.adminChatScreenshot(_name(context, message)),
              ),
            );
            continue;
          }
          if (message.sender != lastSender) {
            items.add(
              Align(
                alignment: message.isMine
                    ? AlignmentDirectional.centerEnd
                    : AlignmentDirectional.centerStart,
                child: Text(_name(context, message), style: muted),
              ),
            );
          }
          lastSender = message.sender;
          items.add(
            ChatMessageBubble(
              key: ValueKey(message.id),
              message: message,
              onLongPress: null,
              onOpenFile: onOpenFile,
            ),
          );
        }
        if (state.page.hasMore) {
          items.add(
            AppLoadMoreFooter(
              failed: state.page.failedMore,
              onRetry: onRetryMore,
            ),
          );
        }
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items(context);
    return AppLoadMoreListener(
      canLoadMore:
          state.messagesStatus == LoadStatus.success &&
          state.page.canLoadMore,
      onLoadMore: onLoadMore,
      builder: (context, controller) => ListView.separated(
        controller: controller,
        padding: EdgeInsets.symmetric(
          horizontal: context.pageMargin,
          vertical: AppSpacing.lg,
        ),
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
        itemBuilder: (context, i) => AppConstrainedContent(
          maxWidth: AppBreakpoints.wideContent,
          child: items[i],
        ),
      ),
    );
  }
}
