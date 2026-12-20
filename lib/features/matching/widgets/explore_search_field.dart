import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// حقل البحث الكبسولي في الاكتشاف، مع زر مسح عند وجود نص.
class ExploreSearchField extends StatefulWidget {
  const ExploreSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
  });

  final String hint;
  final ValueChanged<String> onChanged;

  @override
  State<ExploreSearchField> createState() => _ExploreSearchFieldState();
}

class _ExploreSearchFieldState extends State<ExploreSearchField> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const pill = OutlineInputBorder(
      borderRadius: AppRadius.pillAll,
      borderSide: BorderSide.none,
    );
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      style: Theme.of(context).textTheme.bodyMedium
          ?.copyWith(color: colors.onSurface),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintMaxLines: 1,
        filled: true,
        fillColor: context.extraColors.purpleSoft,
        border: pill,
        enabledBorder: pill,
        focusedBorder: pill.copyWith(
          borderSide: BorderSide(color: colors.primary),
        ),
        constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
        prefixIcon: Icon(
          Icons.search,
          size: AppSizes.iconMd,
          color: colors.onSurfaceVariant,
        ),
        // يظهر زر المسح فقط حين يوجد نص.
        suffixIcon: ListenableBuilder(
          listenable: _controller,
          builder: (context, _) => _controller.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: context.l10n.exploreClearSearch,
                  onPressed: _clear,
                  icon: const Icon(Icons.close, size: AppSizes.iconMd),
                ),
        ),
      ),
    );
  }
}
