import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import 'exchange_summary_row.dart';
import 'request_section_card.dart';

/// «ملخص التبادل المتفق عليه»: ما أعلّمه لزميلي، وما يعلّمني إياه.
class ExchangeSummaryCard extends StatelessWidget {
  const ExchangeSummaryCard({
    super.key,
    required this.gender,
    required this.peerName,
    required this.teachSkill,
    required this.learnSkill,
  });

  final StudentGender gender;
  final String peerName;
  final String teachSkill;
  final String learnSkill;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    return RequestSectionCard(
      title: l10n.exchangeSummaryTitle,
      highlighted: true,
      trailing: Icon(
        Icons.swap_horiz,
        size: AppSizes.iconLg,
        color: colors.secondary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExchangeSummaryRow(
            icon: Icons.school_outlined,
            label: l10n.exchangeSummaryITeach(gender.name, peerName),
            skill: teachSkill,
            background: extra.purpleSoft,
            accent: colors.primary,
          ),
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
              width: AppSizes.backButton,
              height: AppSizes.backButton,
              decoration: BoxDecoration(
                color: extra.purpleSoft,
                shape: BoxShape.circle,
                border: Border.all(color: colors.surfaceContainerHigh),
              ),
              child: Icon(
                Icons.swap_vert,
                size: AppSizes.iconMd,
                color: colors.secondary,
              ),
            ),
          ),
          ExchangeSummaryRow(
            icon: Icons.auto_stories_outlined,
            label: l10n.exchangeSummaryPeerTeaches(gender.name, peerName),
            skill: learnSkill,
            background: extra.turquoiseSoft,
            accent: colors.secondary,
          ),
        ],
      ),
    );
  }
}
