import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/rating_text.dart';
import '../../auth/model/registration_model.dart';
import '../model/match_details_model.dart';
import 'match_party_column.dart';

/// بطاقة التطابق المتدرجة: نوع التبادل، وأنت والزميل بينكما سهم.
class MatchDetailsHeroCard extends StatelessWidget {
  const MatchDetailsHeroCard({
    super.key,
    required this.details,
    required this.youName,
    required this.gender,
  });

  final MatchDetailsModel details;

  /// اسم الطالب الحالي لصورته (أول حرفين).
  final String youName;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final onCard = context.extraColors.onBrandGradient;
    final bright = context.extraColors.turquoiseBright;
    final match = details.match;
    final mutual = match.isMutual;
    final g = gender.name;
    final line = text.bodySmall?.copyWith(color: onCard.withValues(alpha: 0.9));
    Widget caption(String value) =>
        Text(value, textAlign: TextAlign.center, style: line);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: context.extraColors.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            decoration: BoxDecoration(
              // طبقة داكنة شفافة فوق التدرّج كما في بطاقة التطابقات.
              color: colors.onSurface.withValues(alpha: 0.35),
              borderRadius: AppRadius.pillAll,
            ),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: mutual ? l10n.matchMutualChip : l10n.matchOneWayChip,
                  ),
                  const TextSpan(text: ' '),
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Icon(
                      mutual ? Icons.swap_horiz : Icons.arrow_forward,
                      size: AppSizes.iconSm,
                      color: bright,
                    ),
                  ),
                ],
              ),
              style: text.labelLarge?.copyWith(color: onCard),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: MatchPartyColumn(
                  avatarName: youName,
                  title: l10n.matchDetailsYou(g),
                  lines: [
                    caption(switch (details.youTeach) {
                      final skill? when mutual => l10n.matchDetailsYouTeach(
                        g,
                        skill,
                      ),
                      _ => l10n.matchDetailsYouLearnFrom(g),
                    }),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xl),
                // في الأحادي يشير السهم من الزميل إليك (نحو البداية).
                child: Icon(
                  mutual ? Icons.sync_alt : Icons.arrow_back,
                  size: AppSizes.iconLg,
                  color: bright,
                ),
              ),
              Expanded(
                child: MatchPartyColumn(
                  avatarName: match.displayName,
                  title: match.username,
                  ltrTitle: true,
                  lines: [
                    Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.star,
                              size: AppSizes.iconSm,
                              color: bright,
                            ),
                          ),
                          TextSpan(
                            text: ' ${context.ratingText(match.rating)}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          TextSpan(
                            text:
                                ' • ${l10n.matchExchangesCount(match.completedExchanges)}',
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                      style: text.labelLarge?.copyWith(color: onCard),
                    ),
                    caption(l10n.matchDetailsPeerTeaches(g, match.reasonLearn)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
