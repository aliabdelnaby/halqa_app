import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// حقل «ابحث في الأسئلة...»: كبسولة بيضاء بحدود فاتحة وعدسة في البداية.
class HelpSearchField extends StatelessWidget {
  const HelpSearchField({
    super.key,
    required this.initialQuery,
    required this.onChanged,
    this.hint,
  });

  final String initialQuery;
  final ValueChanged<String> onChanged;

  /// نص الحقل الفارغ، و«ابحث في الأسئلة...» بلا قيمة.
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const none = InputBorder.none;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.pillAll,
        border: Border.all(color: colors.surfaceContainerHigh),
        boxShadow: AppShadows.sm(colors.shadow),
      ),
      child: TextFormField(
        initialValue: initialQuery,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: Theme.of(context).textTheme.bodyLarge
            ?.copyWith(color: colors.onSurface),
        decoration: InputDecoration(
          hintText: hint ?? context.l10n.helpSearchHint,
          filled: false,
          border: none,
          enabledBorder: none,
          focusedBorder: none,
          constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
          prefixIcon: Icon(
            Icons.search,
            size: AppSizes.iconMd,
            color: colors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
