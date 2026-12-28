import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../model/profile_completion_model.dart';
import '../model/weekly_availability_model.dart';
import '../../../core/utils/l10n_extension.dart';
import 'availability_card.dart';
import 'profile_completion_hero_card.dart';
import 'profile_completion_steps_card.dart';

/// محتوى إكمال الملف: النسبة، والخطوات، وجدول الأوقات، وتنبيه الخصوصية.
/// خطوة الأوقات الناقصة تمرّر إلى الجدول، وباقي الخطوات تُفتح بـ [onStep].
class ProfileCompletionContent extends StatefulWidget {
  const ProfileCompletionContent({
    super.key,
    required this.completion,
    required this.onStep,
    required this.onToggle,
    required this.onClearAll,
  });

  final ProfileCompletionModel completion;
  final ValueChanged<ProfileCompletionStep> onStep;
  final ValueChanged<AvailabilitySlot> onToggle;
  final VoidCallback onClearAll;

  @override
  State<ProfileCompletionContent> createState() =>
      _ProfileCompletionContentState();
}

class _ProfileCompletionContentState extends State<ProfileCompletionContent> {
  final _timesKey = GlobalKey();

  void _onStep(ProfileCompletionStep step) {
    final times = _timesKey.currentContext;
    if (step == ProfileCompletionStep.availableTimes && times != null) {
      Scrollable.ensureVisible(
        times,
        duration: Durations.medium2,
        curve: Curves.easeOutCubic,
      );
    } else {
      widget.onStep(step);
    }
  }

  @override
  Widget build(BuildContext context) {
    final completion = widget.completion;
    final gender = completion.account.gender;
    return AppScrollPage(
      children: [
        ProfileCompletionHeroCard(percent: completion.percent, gender: gender),
        ProfileCompletionStepsCard(
          completion: completion,
          gender: gender,
          onStep: _onStep,
        ),
        AvailabilityCard(
          key: _timesKey,
          availability: completion.availability,
          gender: gender,
          onToggle: widget.onToggle,
          onClearAll: widget.onClearAll,
        ),
        AppNoteCard(
          icon: Icons.shield,
          text: context.l10n.availabilityPrivacyNote,
          tone: AppNoteTone.teal,
        ),
      ],
    );
  }
}
