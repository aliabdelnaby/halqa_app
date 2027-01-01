import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/chat_message_model.dart';
import 'chat_round_button.dart';

/// حقل الرسالة: زر المرفق، والنص، وزر الميكروفون الذي يصبح «إرسال» حين
/// يُكتب نص. بلا [onAttach] و[onRecord] (قبل فتح الكتابة) يبقى النص وحده.
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    super.key,
    required this.enabled,
    required this.onSendText,
    this.onAttach,
    this.onRecord,
    this.canSend,
  });

  /// معطّل أثناء إرسال رسالة سابقة.
  final bool enabled;
  final ValueChanged<String> onSendText;
  final VoidCallback? onAttach;
  final VoidCallback? onRecord;

  /// يرجع false لنص مرفوض (رقم أو رابط) فيبقى في الحقل ليعدّله الطالب.
  final bool Function(String text)? canSend;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // يتبدّل زر الميكروفون والإرسال مع الكتابة.
    _controller.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    if (widget.canSend?.call(_controller.text.trim()) == false) return;
    widget.onSendText(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final hasText = _controller.text.trim().isNotEmpty;
    final record = widget.onRecord;
    final showSend = hasText || record == null;
    final on = widget.enabled;
    return Row(
      spacing: AppSpacing.sm,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (widget.onAttach != null)
          ChatRoundButton(
            icon: Icons.attach_file,
            tooltip: l10n.sessionChatAttach,
            background: context.extraColors.purpleSoft,
            foreground: colors.primary,
            onPressed: on ? widget.onAttach : null,
          ),
        Expanded(
          child: TextField(
            controller: _controller,
            minLines: 1,
            maxLines: 4,
            // الخادم يرفض الأطول، فيتوقف الحقل عنده بدل «تعذّر الإرسال».
            maxLength: ChatMessageModel.maxTextLength,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              hintText: l10n.sessionChatInputHint,
              counterText: '',
              filled: true,
              fillColor: colors.surfaceContainerLowest,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
              border: OutlineInputBorder(
                borderRadius: AppRadius.cardAll,
                borderSide: BorderSide(color: colors.outlineVariant),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: AppRadius.cardAll,
                borderSide: BorderSide(color: colors.outlineVariant),
              ),
            ),
          ),
        ),
        ChatRoundButton(
          icon: showSend ? Icons.send : Icons.mic,
          tooltip: showSend ? l10n.sessionChatSend : l10n.sessionChatRecord,
          background: colors.secondary,
          foreground: colors.onSecondary,
          onPressed: !on
              ? null
              : (hasText ? _send : (showSend ? null : record)),
        ),
      ],
    );
  }
}
