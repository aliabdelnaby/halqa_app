import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../viewmodel/settings_cubit.dart';

/// زر يبدّل بين العربية والإنجليزية.
class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () => context.read<SettingsCubit>().toggleLanguage(),
      icon: const Icon(Icons.language),
      label: Text(context.l10n.toggleLanguageButton),
    );
  }
}
