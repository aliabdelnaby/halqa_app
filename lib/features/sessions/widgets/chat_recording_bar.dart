import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/chat_message_model.dart';
import 'chat_round_button.dart';
import 'chat_text.dart';

/// شريط التسجيل مكان حقل الرسالة: حذف، ونقطة حمراء بالمدة من دقيقتين،
/// وإرسال.
class ChatRecordingBar extends StatefulWidget {
  const ChatRecordingBar({
    super.key,
    required this.since,
    required this.onCancel,
    required this.onSend,
  });

  final DateTime since;
  final VoidCallback onCancel;
  final VoidCallback onSend;

  @override
  State<ChatRecordingBar> createState() => _ChatRecordingBarState();
}

class _ChatRecordingBarState extends State<ChatRecordingBar> {
  late final Timer _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final elapsed = DateTime.now().difference(widget.since);
    return Row(
      spacing: AppSpacing.sm,
      children: [
        ChatRoundButton(
          icon: Icons.delete_outline,
          tooltip: l10n.sessionChatCancelRecording,
          background: colors.errorContainer,
          foreground: colors.onErrorContainer,
          onPressed: widget.onCancel,
        ),
        Expanded(
          child: Container(
            constraints: const BoxConstraints(
              minHeight: AppSizes.chatRoundButton,
            ),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLowest,
              borderRadius: AppRadius.cardAll,
              border: Border.all(color: colors.outlineVariant),
            ),
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                Icon(
                  Icons.circle,
                  size: AppSizes.badgeDot,
                  color: colors.error,
                ),
                Flexible(
                  child: Text(
                    l10n.sessionChatRecordingTime(
                      context.clock(elapsed),
                      context.clock(ChatAttachmentModel.maxVoice),
                    ),
                    style: text.labelLarge?.copyWith(
                      color: colors.onSurface,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                    maxLines: 1,
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.sessionChatRecording,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: text.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        ChatRoundButton(
          icon: Icons.send,
          tooltip: l10n.sessionChatSend,
          background: colors.secondary,
          foreground: colors.onSecondary,
          onPressed: widget.onSend,
        ),
      ],
    );
  }
}
