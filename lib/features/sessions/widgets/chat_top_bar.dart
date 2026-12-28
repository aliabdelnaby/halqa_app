import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_back_button.dart';
import '../model/session_model.dart';
import 'chat_status_line.dart';

/// رأس الشات الأبيض: الرجوع، وصورة الزميل باسم المستخدم وحالة الجلسة،
/// و«إنهاء الجلسة» أثناءها فقط، وقائمة [menu].
class ChatTopBar extends StatelessWidget {
  const ChatTopBar({
    super.key,
    required this.session,
    required this.phase,
    required this.menu,
    required this.onBack,
    required this.onEnd,
  });

  final SessionModel session;
  final SessionRoomPhase phase;
  final Widget menu;
  final VoidCallback onBack;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pageMargin,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            spacing: AppSpacing.sm,
            children: [
              AppBackButton(onPressed: onBack, tinted: true),
              AppAvatar(
                name: session.peerName,
                size: AppSizes.avatarMd,
                branded: true,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      session.peerHandle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    ChatStatusLine(session: session),
                  ],
                ),
              ),
              if (phase == SessionRoomPhase.live)
                Flexible(
                  child: OutlinedButton(
                    onPressed: onEnd,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.error,
                      side: BorderSide(color: colors.error),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                    ),
                    child: Text(
                      context.l10n.sessionChatEnd,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              menu,
            ],
          ),
        ),
      ),
    );
  }
}
