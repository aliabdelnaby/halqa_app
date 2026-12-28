import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';

/// الشريط السفلي للشات بخلفيته البيضاء وحدّه العلوي: يحمل [child] (حقل
/// الرسالة أو شريط التسجيل)، أو سطر القفل حين تُغلق المحادثة.
class ChatBottomBar extends StatelessWidget {
  const ChatBottomBar({super.key, this.child, this.cancelled = false});

  /// بلا قيمة: المحادثة مغلقة للقراءة فقط.
  final Widget? child;

  /// الجلسة أُلغيت، فيشرح سطر القفل ذلك بدل انتهاء المدة.
  final bool cancelled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final closed = child == null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: closed
            ? colors.surfaceContainerHigh
            : colors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pageMargin,
            vertical: AppSpacing.md,
          ),
          child: AppConstrainedContent(
            maxWidth: AppBreakpoints.wideContent,
            child: child ?? _ClosedLine(cancelled: cancelled),
          ),
        ),
      ),
    );
  }
}

class _ClosedLine extends StatelessWidget {
  const _ClosedLine({required this.cancelled});

  final bool cancelled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.sm,
      children: [
        Icon(
          Icons.lock_outline,
          size: AppSizes.iconMd,
          color: colors.onSurface,
        ),
        Flexible(
          child: Text(
            cancelled
                ? context.l10n.sessionChatCancelledNote
                : context.l10n.sessionChatClosed,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}
