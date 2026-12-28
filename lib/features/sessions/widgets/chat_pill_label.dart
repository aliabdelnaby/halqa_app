import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// سطر في منتصف الشات: فاصل اليوم («اليوم») بنفسجي فاتح، أو رسالة النظام
/// («تم قبول التبادل...») رمادية مع [system].
class ChatPillLabel extends StatelessWidget {
  const ChatPillLabel({super.key, required this.text, this.system = false});

  final String text;
  final bool system;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: system
              ? colors.surfaceContainerHigh
              : context.extraColors.purpleSoft,
          borderRadius: AppRadius.pillAll,
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
      ),
    );
  }
}
