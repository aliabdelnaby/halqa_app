import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/match_filter_model.dart';

/// «الحد الأدنى للتطابق»: منزلق من 50% إلى 100% بخطوات 5%.
class MatchMinScoreSlider extends StatelessWidget {
  const MatchMinScoreSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  static const int _step = 5;

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final muted = text.labelMedium?.copyWith(color: colors.onSurfaceVariant);
    const floor = MatchFilterModel.minScoreFloor;
    const ceiling = MatchFilterModel.minScoreCeiling;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                l10n.matchFilterMinScore,
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            Text(
              l10n.matchScore(value),
              style: text.titleSmall?.copyWith(color: colors.secondary),
            ),
          ],
        ),
        Slider(
          value: value.toDouble(),
          min: floor.toDouble(),
          max: ceiling.toDouble(),
          divisions: (ceiling - floor) ~/ _step,
          label: l10n.matchScore(value),
          activeColor: colors.secondary,
          onChanged: (v) => onChanged(v.round()),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(l10n.matchScore(floor), style: muted),
            Text(l10n.matchScore(ceiling), style: muted),
          ],
        ),
      ],
    );
  }
}
