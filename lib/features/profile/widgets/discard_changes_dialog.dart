import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// «تجاهل التغييرات؟» عند الخروج من تعديل الملف بتعديلات غير محفوظة.
/// يرجع true عند التجاهل.
Future<bool> showDiscardChangesDialog(
  BuildContext context,
  StudentGender gender,
) async {
  final discard = await showDialog<bool>(
    context: context,
    builder: (context) => _DiscardChangesDialog(gender: gender),
  );
  return discard ?? false;
}

class _DiscardChangesDialog extends StatelessWidget {
  const _DiscardChangesDialog({required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final extra = context.extraColors;
    return Dialog(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.lg,
          children: [
            Row(
              spacing: AppSpacing.md,
              children: [
                Container(
                  width: AppSizes.iconButton,
                  height: AppSizes.iconButton,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: extra.warningContainer,
                  ),
                  child: Icon(
                    Icons.warning_amber_rounded,
                    size: AppSizes.iconMd,
                    color: extra.onWarningContainer,
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.profileDiscardTitle,
                    style: text.titleLarge?.copyWith(color: colors.onSurface),
                  ),
                ),
              ],
            ),
            Text(
              l10n.profileDiscardBody(gender.name),
              style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
            ),
            Row(
              spacing: AppSpacing.md,
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: Text(
                      l10n.profileDiscardKeepEditing,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                Expanded(
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.errorContainer,
                      foregroundColor: colors.onErrorContainer,
                    ),
                    child: Text(
                      l10n.profileDiscardConfirm,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
