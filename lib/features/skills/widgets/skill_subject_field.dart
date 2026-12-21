import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// حقل «المادة» الإلزامي بشكل القائمة المنسدلة، والضغط يفتح لوحة الاختيار.
/// حدوده تركوازية بعد الاختيار كما في التصميم.
class SkillSubjectField extends StatelessWidget {
  const SkillSubjectField({
    super.key,
    required this.value,
    required this.hint,
    required this.onTap,
  });

  /// اسم المادة المختارة، أو null.
  final String? value;
  final String hint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final text = theme.textTheme;
    final border = theme.inputDecorationTheme.enabledBorder;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text.rich(
          TextSpan(
            text: context.l10n.skillFormSubject,
            children: [
              TextSpan(
                text: ' *',
                style: TextStyle(color: colors.error),
              ),
            ],
          ),
          style: text.labelLarge?.copyWith(color: colors.onSurface),
        ),
        Semantics(
          button: true,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              customBorder: border,
              child: InputDecorator(
                isEmpty: value == null,
                decoration: InputDecoration(
                  hintText: hint,
                  hintMaxLines: 1,
                  constraints: const BoxConstraints(
                    minHeight: AppSizes.inputHeight,
                  ),
                  enabledBorder: value == null
                      ? null
                      : border?.copyWith(
                          borderSide: BorderSide(color: colors.secondary),
                        ),
                  suffixIcon: Icon(
                    Icons.expand_more,
                    size: AppSizes.iconMd,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                child: Text(
                  value ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodyLarge?.copyWith(color: colors.onSurface),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
