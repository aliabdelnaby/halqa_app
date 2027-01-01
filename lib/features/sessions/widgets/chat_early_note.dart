import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/session_model.dart';

/// سطر فوق حقل الرسالة قبل فتح الكتابة: ما بقي من رسائل ما قبل الموعد،
/// أو موعد فتح الكتابة حين تنتهي (فيحل محل الحقل).
class ChatEarlyNote extends StatelessWidget {
  const ChatEarlyNote({super.key, required this.left});

  final int left;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final locked = left == 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.sm,
      children: [
        Icon(
          locked ? Icons.lock_clock_outlined : Icons.schedule,
          size: AppSizes.iconMd,
          color: locked ? colors.onSurface : colors.secondary,
        ),
        Flexible(
          child: Text(
            locked
                ? l10n.sessionChatEarlyLocked(
                    SessionModel.writingOpensBefore.inMinutes,
                  )
                : l10n.sessionChatEarlyLeft(left),
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
