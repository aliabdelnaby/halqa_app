import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/registration_model.dart';
import '../model/profile_completion_model.dart';
import 'profile_completion_step_tile.dart';

/// «خطوات إكمال الملف» الخمس بفواصل بينها. الخطوة الناقصة تُفتح بـ [onStep].
class ProfileCompletionStepsCard extends StatelessWidget {
  const ProfileCompletionStepsCard({
    super.key,
    required this.completion,
    required this.gender,
    required this.onStep,
  });

  final ProfileCompletionModel completion;
  final StudentGender gender;
  final ValueChanged<ProfileCompletionStep> onStep;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final steps = ProfileCompletionStep.values;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.lg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
            child: Text(
              context.l10n.profileCompletionStepsTitle,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: colors.onSurface),
            ),
          ),
          for (final (index, step) in steps.indexed) ...[
            if (index > 0)
              Divider(height: 1, color: colors.surfaceContainerHigh),
            _tile(context, step),
          ],
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, ProfileCompletionStep step) {
    final l10n = context.l10n;
    final done = completion.isDone(step);
    final account = completion.account;
    final g = gender.name;
    final (title, subtitle) = switch (step) {
      ProfileCompletionStep.basicInfo => (
        l10n.profileCompletionStepBasic,
        l10n.profileCompletionStepBasicHint,
      ),
      ProfileCompletionStep.bio => (
        l10n.profileCompletionStepBio,
        done ? null : l10n.profileCompletionStepBioHint(g),
      ),
      ProfileCompletionStep.teachSkills => (
        l10n.profileCompletionStepTeach,
        done
            ? l10n.profileCompletionSkillsCount(account.teachSkills.length)
            : l10n.profileCompletionSkillsHint(g),
      ),
      ProfileCompletionStep.learnSkills => (
        l10n.profileCompletionStepLearn,
        done
            ? l10n.profileCompletionSkillsCount(account.learnSkills.length)
            : l10n.profileCompletionSkillsHint(g),
      ),
      ProfileCompletionStep.availableTimes => (
        l10n.profileCompletionStepTimes,
        done
            ? l10n.profileCompletionWeeklyPeriods(completion.availability.count)
            : l10n.profileCompletionTimesHint(g),
      ),
    };
    return ProfileCompletionStepTile(
      title: title,
      subtitle: subtitle,
      done: done,
      onTap: done ? null : () => onStep(step),
    );
  }
}
