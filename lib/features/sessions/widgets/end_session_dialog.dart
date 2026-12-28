import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// «إنهاء الجلسة؟» قبل التقييم. يرجع true عند «إنهاء وتقييم».
Future<bool> showEndSessionDialog(
  BuildContext context,
  StudentGender gender,
) async {
  final end = await showDialog<bool>(
    context: context,
    builder: (context) {
      final l10n = context.l10n;
      final colors = Theme.of(context).colorScheme;
      final text = Theme.of(context).textTheme;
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
                      color: context.extraColors.purpleSoft,
                    ),
                    child: Icon(
                      Icons.task_alt,
                      size: AppSizes.iconMd,
                      color: colors.primary,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      l10n.sessionEndTitle,
                      style: text.titleLarge?.copyWith(color: colors.onSurface),
                    ),
                  ),
                ],
              ),
              Text(
                l10n.sessionEndBody(gender.name),
                style: text.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  l10n.sessionEndConfirm,
                  textAlign: TextAlign.center,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  l10n.sessionEndContinue,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
  return end ?? false;
}
