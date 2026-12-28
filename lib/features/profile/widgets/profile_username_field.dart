import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/username_policy.dart';

/// حقل اسم المستخدم: لاتيني من اليسار دائماً وقبله «@»، وعند الخطأ حدود حمراء
/// وأيقونة تنبيه ونص الخطأ تحته باتجاه الواجهة.
class ProfileUsernameField extends StatelessWidget {
  const ProfileUsernameField({
    super.key,
    required this.initialText,
    required this.onChanged,
    this.errorText,
  });

  final String initialText;
  final ValueChanged<String> onChanged;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final inputTheme = Theme.of(context).inputDecorationTheme;
    final hasError = errorText != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          context.l10n.usernameLabel,
          style: text.labelLarge?.copyWith(color: colors.onSurface),
        ),
        // الحقل كله من اليسار حتى تبقى «@» ملاصقة للاسم في اللغتين.
        Directionality(
          textDirection: TextDirection.ltr,
          child: TextFormField(
            initialValue: initialText,
            onChanged: onChanged,
            maxLength: UsernamePolicy.maxLength,
            keyboardType: TextInputType.visiblePassword,
            autocorrect: false,
            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            style: text.bodyLarge?.copyWith(color: colors.onSurface),
            decoration: InputDecoration(
              prefixText: '@ ',
              counterText: '',
              constraints: const BoxConstraints(
                minHeight: AppSizes.inputHeight,
              ),
              enabledBorder: hasError ? inputTheme.errorBorder : null,
              focusedBorder: hasError ? inputTheme.focusedErrorBorder : null,
              suffixIcon: hasError
                  ? Icon(
                      Icons.error_outline,
                      size: AppSizes.iconMd,
                      color: colors.error,
                    )
                  : null,
            ),
          ),
        ),
        if (errorText case final message?)
          Text(message, style: text.bodySmall?.copyWith(color: colors.error)),
      ],
    );
  }
}
