import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../auth/model/registration_model.dart';
import '../model/match_factor.dart';
import 'match_factor_row.dart';
import 'match_sheet_header.dart';

/// لوحة «كيف نحسب نسبة التطابق؟» بالعوامل الثلاثة وأوزانها.
Future<void> showMatchHowSheet(
  BuildContext context, {
  required StudentGender gender,
}) => showModalBottomSheet<void>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => MatchHowSheet(gender: gender),
);

class MatchHowSheet extends StatelessWidget {
  const MatchHowSheet({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final g = gender.name;
    final margin = context.pageMargin;
    final factors = {
      MatchFactor.skills: (
        l10n.matchFactorSkills,
        l10n.matchFactorSkillsHint(g),
        colors.secondary,
      ),
      MatchFactor.mutual: (
        l10n.matchFactorMutual,
        l10n.matchFactorMutualHint(g),
        colors.primary,
      ),
      MatchFactor.level: (
        l10n.matchFactorLevel,
        l10n.matchFactorLevelHint(g),
        context.extraColors.turquoiseBright,
      ),
    };
    return ListView(
      shrinkWrap: true,
      padding: EdgeInsetsDirectional.fromSTEB(margin, 0, margin, AppSpacing.xl),
      children: [
        MatchSheetHeader(
          title: l10n.matchesHowLink,
          trailing: AppIconCircleButton(
            icon: Icons.close,
            tooltip: l10n.skillSubjectSheetClose,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.matchHowSubtitle(g),
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
        for (final MapEntry(key: factor, value: (title, hint, color))
            in factors.entries) ...[
          const SizedBox(height: AppSpacing.lg),
          MatchFactorRow(
            title: title,
            hint: hint,
            weight: factor.weight,
            color: color,
          ),
        ],
        const SizedBox(height: AppSpacing.xl),
        AppNoteCard(
          icon: Icons.verified_user,
          text: l10n.matchHowNote(g),
          tone: AppNoteTone.teal,
        ),
      ],
    );
  }
}
