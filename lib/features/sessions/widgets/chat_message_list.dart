import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_load_more_footer.dart';
import '../../../shared/widgets/app_load_more_listener.dart';
import '../../auth/model/registration_model.dart';
import '../model/chat_message_model.dart';
import '../model/session_model.dart';
import 'chat_goals_card.dart';
import 'chat_message_bubble.dart';
import 'chat_pill_label.dart';

/// الرسائل من الأحدث في الأسفل: بطاقة الأهداف، ورسالة قبول التبادل، ثم
/// الرسائل مع فاصل لكل يوم. القائمة معكوسة فتبقى آخر رسالة ظاهرة.
class ChatMessageList extends StatelessWidget {
  const ChatMessageList({
    super.key,
    required this.session,
    required this.messages,
    required this.gender,
    required this.onLongPress,
    required this.onOpenFile,
    this.hasOlder = false,
    this.loadingOlder = false,
    this.olderFailed = false,
    this.onLoadOlder,
  });

  final SessionModel session;
  final List<ChatMessageModel> messages;
  final StudentGender gender;
  final void Function(ChatMessageModel message) onLongPress;
  final ValueChanged<ChatAttachmentModel> onOpenFile;

  /// في الخادم رسائل أقدم: تظهر بالتمرير لأعلى بدل بطاقة الأهداف ورسالة
  /// القبول، لأنهما أول الشات.
  final bool hasOlder;
  final bool loadingOlder;
  final bool olderFailed;
  final VoidCallback? onLoadOlder;

  String _day(BuildContext context, DateTime at) {
    final now = DateTime.now();
    final days =
        DateTime(
          now.year,
          now.month,
          now.day,
        ).difference(DateTime(at.year, at.month, at.day)).inHours ~/
        24;
    return switch (days) {
      0 => context.l10n.sessionChatToday,
      1 => context.l10n.sessionChatYesterday,
      _ => context.weekday(at),
    };
  }

  /// «أخذتَ لقطة شاشة» أو «أخذ فلان لقطة شاشة»، والزميل من جنس الطالب نفسه.
  Widget _screenshotLine(BuildContext context, ChatMessageModel message) {
    final l10n = context.l10n;
    return ChatPillLabel(
      key: ValueKey(message.id),
      system: true,
      text: message.isMine
          ? l10n.sessionChatScreenshotMine(gender.name)
          : l10n.sessionChatScreenshotPeer(gender.name, session.peerName),
    );
  }

  /// العناصر بترتيب القراءة من الأعلى.
  List<Widget> _items(BuildContext context) {
    final accepted = ChatPillLabel(
      system: true,
      text: context.l10n.sessionChatAccepted(
        context.weekday(session.startsAt),
        context.timeOfDay(session.startsAt),
        session.durationMinutes,
      ),
    );
    final items = <Widget>[
      if (hasOlder)
        AppLoadMoreFooter(failed: olderFailed, onRetry: onLoadOlder ?? () {})
      else
        ChatGoalsCard(session: session, gender: gender),
    ];
    String? lastDay;
    for (final message in messages) {
      final day = _day(context, message.sentAt);
      if (day != lastDay) items.add(ChatPillLabel(text: day));
      if (lastDay == null && !hasOlder) items.add(accepted);
      lastDay = day;
      if (message.kind == ChatMessageKind.screenshot) {
        items.add(_screenshotLine(context, message));
        continue;
      }
      items.add(
        ChatMessageBubble(
          key: ValueKey(message.id),
          message: message,
          onLongPress: message.kind == ChatMessageKind.text || !message.isMine
              ? () => onLongPress(message)
              : null,
          onOpenFile: onOpenFile,
        ),
      );
    }
    if (lastDay == null && !hasOlder) items.add(accepted);
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items(context).reversed.toList();
    final margin = context.pageMargin;
    return AppLoadMoreListener(
      canLoadMore:
          hasOlder && !loadingOlder && !olderFailed && onLoadOlder != null,
      onLoadMore: onLoadOlder ?? () {},
      builder: (context, controller) => ListView.separated(
        controller: controller,
        reverse: true,
        padding: EdgeInsets.symmetric(
          horizontal: margin,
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
