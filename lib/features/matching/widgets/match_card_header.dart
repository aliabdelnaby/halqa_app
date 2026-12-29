import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/rating_text.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../model/match_suggestion_model.dart';
import 'match_score_ring.dart';

/// رأس بطاقة التطابق: الصورة، واسم المستخدم ونوع التبادل، والتقييم وعدد
/// التبادلات، ووسم التوافق، ثم النسبة.
class MatchCardHeader extends StatelessWidget {
  const MatchCardHeader({super.key, required this.match});

  final MatchSuggestionModel match;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final warning = context.extraColors.warning;
    return Row(
      spacing: AppSpacing.md,
      children: [
        AppAvatar(name: match.displayName, size: AppSizes.avatarLg),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  // اسم المستخدم لاتيني فيُعرض باتجاهه في الواجهة العربية.
                  Text(
                    match.username,
                    textDirection: TextDirection.ltr,
                    style: text.titleMedium?.copyWith(color: colors.onSurface),
                  ),
                  AppStatusChip(
                    label: match.isMutual
                        ? l10n.matchMutualChip
                        : l10n.matchOneWayChip,
                    tone: match.isMutual
                        ? AppChipTone.teal
                        : AppChipTone.purple,
                  ),
                ],
              ),
              Text.rich(
                TextSpan(
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Icon(
                        Icons.star,
                        size: AppSizes.iconSm,
                        color: warning,
                      ),
                    ),
                    TextSpan(
                      text: ' ${context.ratingText(match.rating)}',
                      style: TextStyle(
                        color: warning,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextSpan(
                      text:
                          ' • ${l10n.matchExchangesCount(match.completedExchanges)}',
                    ),
                  ],
                ),
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
              AppStatusChip(
                label: l10n.matchCompatibleChip,
                tone: AppChipTone.success,
                icon: Icons.verified_user,
              ),
            ],
          ),
        ),
        MatchScoreRing(score: match.score, teal: match.isMutual),
      ],
    );
  }
}
