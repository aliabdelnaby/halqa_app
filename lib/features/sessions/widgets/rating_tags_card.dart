import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_rating_model.dart';

/// «ما الذي أعجبك؟» (4 نجوم فأكثر) أو «ما الذي يمكن تحسينه؟»: شرائح
/// متعددة الاختيار، و«أخرى» تُظهر حقل نص حتى 150 حرفاً.
class RatingTagsCard extends StatelessWidget {
  const RatingTagsCard({
    super.key,
    required this.stars,
    required this.selected,
    required this.gender,
    required this.onToggle,
    required this.onNote,
    this.noteHasContact = false,
  });

  final int stars;
  final Set<RatingTag> selected;
  final StudentGender gender;
  final ValueChanged<RatingTag> onToggle;
  final ValueChanged<String> onNote;
  final bool noteHasContact;

  String _label(BuildContext context, RatingTag tag) {
    final l10n = context.l10n;
    final g = gender.name;
    return switch (tag) {
      RatingTag.clearExplanation => l10n.ratingTagClear,
      RatingTag.punctual => l10n.ratingTagPunctual(g),
      RatingTag.patient => l10n.ratingTagPatient(g),
      RatingTag.goalsMet => l10n.ratingTagGoalsMet,
      RatingTag.usefulMaterials => l10n.ratingTagUseful,
      RatingTag.late => l10n.ratingTagLate(g),
      RatingTag.unclearExplanation => l10n.ratingTagUnclear,
      RatingTag.goalsMissed => l10n.ratingTagGoalsMissed,
      RatingTag.connectionIssue => l10n.ratingTagConnection,
      RatingTag.other => l10n.ratingTagOther,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final positive = stars >= SessionRatingModel.positiveFrom;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Text(
            positive
                ? l10n.ratingLikedTitle(gender.name)
                : l10n.ratingImproveTitle,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(color: colors.onSurface),
          ),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final tag in RatingTag.forStars(stars))
                FilterChip(
                  label: Text(_label(context, tag)),
                  selected: selected.contains(tag),
                  onSelected: (_) => onToggle(tag),
                  selectedColor: colors.secondary,
                  checkmarkColor: colors.onSecondary,
                  labelStyle: TextStyle(
                    color: selected.contains(tag)
                        ? colors.onSecondary
                        : colors.onSurface,
                  ),
                ),
            ],
          ),
          if (selected.contains(RatingTag.other))
            AppLabeledTextField(
              label: l10n.ratingTagOther,
              hint: l10n.ratingNoteHint(gender.name),
              maxLength: SessionRatingModel.maxNoteLength,
              onChanged: onNote,
              errorText: noteHasContact ? l10n.contactInfoFieldError : null,
            ),
        ],
      ),
    );
  }
}
