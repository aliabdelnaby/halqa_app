import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_primary_button.dart';

/// الشريط الثابت أسفل تعديل الملف: «حفظ التغييرات» (معطّل بلا تعديل صالح)
/// و«إلغاء».
class ProfileEditFooter extends StatelessWidget {
  const ProfileEditFooter({
    super.key,
    required this.onSave,
    required this.onCancel,
    this.isSaving = false,
  });

  /// null حين لا يوجد ما يُحفظ أو في الحقول خطأ.
  final VoidCallback? onSave;
  final VoidCallback onCancel;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            context.pageMargin,
            AppSpacing.lg,
            context.pageMargin,
            AppSpacing.sm,
          ),
          child: AppConstrainedContent(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.xs,
              children: [
                AppPrimaryButton(
                  label: context.l10n.profileEditSave,
                  isLoading: isSaving,
                  onPressed: onSave,
                ),
                Center(
                  child: InkWell(
                    onTap: onCancel,
                    borderRadius: AppRadius.inputAll,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      child: Text(
                        context.l10n.profileEditCancel,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.labelLarge
                            ?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
