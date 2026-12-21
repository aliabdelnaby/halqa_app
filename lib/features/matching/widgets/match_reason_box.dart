import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/match_suggestion_model.dart';

/// «لماذا نرشح هذا التطابق؟» بسببه: تبادل في الاتجاهين، أو هو يعلّمك فقط.
class MatchReasonBox extends StatelessWidget {
  const MatchReasonBox({super.key, required this.match, required this.gender});

  final MatchSuggestionModel match;

  /// جنس الطالب الحالي، وهو جنس المقترح أيضاً.
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final g = gender.name;
    final reason = switch (match.reasonTeach) {
      final teach? when match.isMutual => l10n.matchReasonMutual(
        g,
        teach,
        match.reasonLearn,
      ),
      _ => l10n.matchReasonOneWay(g, match.reasonLearn),
    };
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.surfaceContainerHighest),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.md,
        children: [
          Icon(
            // سهم واحد للأحادي ينعكس مع الاتجاه.
            match.isMutual ? Icons.swap_horiz : Icons.arrow_forward,
            size: AppSizes.iconMd,
            color: match.isMutual ? colors.secondary : colors.primary,
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${l10n.matchReasonTitle} ',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: reason),
                ],
              ),
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: colors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
