import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// تأكيد الحظر قبل تنفيذه. ترجع true عند التأكيد.
Future<bool> showBlockStudentSheet(
  BuildContext context, {
  required StudentGender gender,
  required String username,
}) async =>
    await showModalBottomSheet<bool>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => BlockStudentSheet(gender: gender, username: username),
    ) ??
    false;

class BlockStudentSheet extends StatelessWidget {
  const BlockStudentSheet({
    super.key,
    required this.gender,
    required this.username,
  });

  final StudentGender gender;
  final String username;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final margin = context.pageMargin;
    return SingleChildScrollView(
      padding: EdgeInsetsDirectional.fromSTEB(margin, 0, margin, AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Center(
            child: Container(
              width: AppSizes.messageIconBox,
              height: AppSizes.messageIconBox,
              decoration: BoxDecoration(
                color: colors.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.block,
                size: AppSizes.iconLg,
                color: colors.error,
              ),
            ),
          ),
          Text(
            l10n.blockSheetTitle(username),
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(color: colors.onSurface),
          ),
          Text(
            l10n.blockSheetBody(gender.name),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.xs),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            child: Text(l10n.studentBlockAction, textAlign: TextAlign.center),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.blockCancel, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
