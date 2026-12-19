import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_pill_button.dart';
import '../viewmodel/settings_cubit.dart';

/// زر صغير يبدّل اللغة: يعرض اختصار اللغة الأخرى (EN أو ع)،
/// واسمها كاملاً في التلميح ولقارئ الشاشة.
class LanguageSwitchButton extends StatelessWidget {
  const LanguageSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AppPillButton(
      label: l10n.languageShortName,
      leadingIcon: Icons.translate,
      tooltip: l10n.toggleLanguageButton,
      onPressed: context.read<SettingsCubit>().toggleLanguage,
    );
  }
}
