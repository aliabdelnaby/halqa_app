import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/student_public_profile_model.dart';
import 'profile_section_title.dart';
import 'student_activity_stat_tile.dart';

/// «نشاطي في حلقة»: الجلسات المكتملة والمهارات المشتركة والنقاط.
class StudentActivitySection extends StatelessWidget {
  const StudentActivitySection({super.key, required this.profile});

  final StudentPublicProfileModel profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        ProfileSectionTitle(text: l10n.studentProfileActivityTitle),
        // IntrinsicHeight حتى تبقى المربعات الثلاثة بارتفاع واحد.
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.sm,
            children: [
              Expanded(
                child: StudentActivityStatTile(
                  icon: Icons.video_chat,
                  iconColor: colors.primary,
                  value: profile.completedSessions,
                  label: l10n.studentProfileSessionsStat,
                ),
              ),
              Expanded(
                child: StudentActivityStatTile(
                  icon: Icons.psychology,
                  iconColor: colors.primary,
                  value: profile.sharedSkillsCount,
                  label: l10n.studentProfileSkillsStat,
                ),
              ),
              Expanded(
                child: StudentActivityStatTile(
                  icon: Icons.stars,
                  iconColor: colors.secondary,
                  value: profile.points,
                  label: l10n.studentProfilePointsStat,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
