import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/match_subject.dart';
import 'match_choice_pill.dart';

/// «المادة» في التصفية: اختيار متعدد، والمختارة تركوازية ممتلئة.
class MatchSubjectChips extends StatelessWidget {
  const MatchSubjectChips({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final Set<MatchSubject> selected;
  final ValueChanged<MatchSubject> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final labels = {
      MatchSubject.math: l10n.matchSubjectMath,
      MatchSubject.physics: l10n.matchSubjectPhysics,
      MatchSubject.computer: l10n.matchSubjectComputer,
      MatchSubject.english: l10n.matchSubjectEnglish,
      MatchSubject.other: l10n.skillSubjectOther,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Text(
          l10n.matchFilterSubject,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(color: colors.onSurface),
        ),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final MapEntry(key: subject, value: label) in labels.entries)
              MatchChoicePill(
                label: label,
                selected: selected.contains(subject),
                background: selected.contains(subject)
                    ? colors.secondary
                    : colors.surfaceContainerLow,
                foreground: selected.contains(subject)
                    ? colors.onSecondary
                    : colors.onSurface,
                onTap: () => onToggle(subject),
              ),
          ],
        ),
      ],
    );
  }
}
