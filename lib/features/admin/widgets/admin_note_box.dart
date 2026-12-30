import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// نص الطالب (نص البلاغ) في صندوق رمادي فاتح بحدود.
class AdminNoteBox extends StatelessWidget {
  const AdminNoteBox({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: AppRadius.inputAll,
        border: Border.all(color: colors.surfaceContainerHigh),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium
            ?.copyWith(color: colors.onSurface),
      ),
    );
  }
}
