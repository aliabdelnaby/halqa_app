import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../model/chat_message_model.dart';
import 'chat_file_content.dart';
import 'chat_image_content.dart';
import 'chat_voice_content.dart';

/// فقاعة رسالة بوقتها: رسائلي بنفسجية في نهاية السطر (اليسار بالعربية) مع
/// علامة القراءة، ورسائل الزميل بيضاء بحدود في بدايته. الضغط المطوّل يفتح
/// إجراءات الرسالة.
class ChatMessageBubble extends StatelessWidget {
  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.onLongPress,
    required this.onOpenFile,
  });

  final ChatMessageModel message;
  final VoidCallback? onLongPress;
  final ValueChanged<ChatAttachmentModel> onOpenFile;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final mine = message.isMine;
    final maxWidth =
        MediaQuery.sizeOf(context).width * AppSizes.chatBubbleWidthFactor;
    final padded = message.kind == ChatMessageKind.text;
    return Column(
      crossAxisAlignment: mine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      spacing: AppSpacing.xs,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Material(
            color: mine ? colors.primary : colors.surfaceContainerLowest,
            shape: RoundedRectangleBorder(
              borderRadius: AppRadius.cardAll,
              side: mine
                  ? BorderSide.none
                  : BorderSide(color: colors.surfaceContainerHigh),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onLongPress: onLongPress,
              child: Padding(
                padding: padded
                    ? const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.md,
                      )
                    : const EdgeInsets.all(AppSpacing.sm),
                child: _content(context, mine),
              ),
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            Text(
              context.timeOfDay(message.sentAt),
              style: text.labelSmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            if (mine)
              Icon(
                Icons.done_all,
                size: AppSizes.iconSm,
                color: colors.secondary,
              ),
          ],
        ),
      ],
    );
  }

  Widget _content(BuildContext context, bool mine) {
    final colors = Theme.of(context).colorScheme;
    return switch (message.kind) {
      ChatMessageKind.text => Text(
        message.text,
        style: Theme.of(context).textTheme.bodyLarge
            ?.copyWith(color: mine ? colors.onPrimary : colors.onSurface),
      ),
      ChatMessageKind.voice => ChatVoiceContent(message: message),
      ChatMessageKind.image => ChatImageContent(
        attachment: message.attachment!,
      ),
      ChatMessageKind.file => ChatFileContent(
        attachment: message.attachment!,
        mine: mine,
        onOpen: () => onOpenFile(message.attachment!),
      ),
      // يُعرض سطر نظام في ChatMessageList لا فقاعة.
      ChatMessageKind.screenshot => const SizedBox.shrink(),
    };
  }
}
