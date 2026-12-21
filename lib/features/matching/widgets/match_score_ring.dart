import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// نسبة التطابق في حلقة دائرية: تركوازية للمتبادل وبنفسجية للأحادي.
class MatchScoreRing extends StatelessWidget {
  const MatchScoreRing({super.key, required this.score, required this.teal});

  final int score;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final color = teal ? colors.secondary : colors.primary;
    return Semantics(
      label: l10n.matchScoreSemantics(score),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: AppSizes.matchScoreRing,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CircularProgressIndicator(
              value: score / 100,
              strokeWidth: AppSizes.matchScoreStroke,
              color: color,
              backgroundColor: context.extraColors.purpleSoft,
            ),
            // FittedBox حتى يبقى الرقم داخل الحلقة مع تكبير الخط.
            Padding(
              padding: const EdgeInsets.all(AppSizes.matchScoreStroke * 2),
              child: FittedBox(
                child: Text(
                  l10n.matchScore(score),
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: color),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
