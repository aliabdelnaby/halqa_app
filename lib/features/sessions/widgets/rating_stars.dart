import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/session_rating_model.dart';

/// خمس نجوم كبيرة: الضغط على نجمة يختار عددها.
class RatingStars extends StatelessWidget {
  const RatingStars({super.key, required this.stars, required this.onChanged});

  final int stars;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Wrap(
      alignment: WrapAlignment.center,
      children: [
        for (var i = 1; i <= SessionRatingModel.maxStars; i++)
          Semantics(
            selected: i <= stars,
            child: IconButton(
              onPressed: () => onChanged(i),
              tooltip: l10n.ratingStarSemantics(i),
              iconSize: AppSizes.ratingStar,
              icon: Icon(
                i <= stars ? Icons.star_rounded : Icons.star_outline_rounded,
                color: i <= stars
                    ? context.extraColors.warning
                    : colors.outlineVariant,
              ),
            ),
          ),
      ],
    );
  }
}
