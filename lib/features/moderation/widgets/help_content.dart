import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../auth/model/registration_model.dart';
import '../model/help_faq.dart';
import '../viewmodel/help_cubit.dart';
import 'charter_section.dart';
import 'help_center_section.dart';
import 'support_section.dart';

/// جسم المساعدة والأمان: التبويبات الثلاثة ثم محتوى المختار منها.
class HelpContent extends StatelessWidget {
  const HelpContent({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<HelpCubit>();
    final state = context.watch<HelpCubit>().state;
    return AppScrollPage(
      children: [
        AppSegmentedTabs(
          labels: [l10n.helpTabCenter, l10n.helpTabSupport, l10n.helpTabCharter],
          selectedIndex: state.tab.index,
          onChanged: (i) => cubit.selectTab(HelpTab.values[i]),
          outlined: true,
        ),
        switch (state.tab) {
          HelpTab.center => HelpCenterSection(state: state, gender: gender),
          HelpTab.support => SupportSection(state: state, gender: gender),
          HelpTab.charter => const CharterSection(),
        },
      ],
    );
  }
}
