import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../skills/model/profile_skill_model.dart';
import 'profile_section_title.dart';
import 'profile_skill_card.dart';

/// قسم مهارات في الملف: عنوان ثم بطاقة لكل مهارة.
class ProfileSkillsSection extends StatelessWidget {
  const ProfileSkillsSection({
    super.key,
    required this.title,
    required this.skills,
    this.teal = false,
  });

  final String title;
  final List<ProfileSkillModel> skills;

  /// مهارات التعلم بأيقونات تركوازية، ومهارات التعليم بنفسجية.
  final bool teal;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        ProfileSectionTitle(text: title),
        for (final skill in skills) ProfileSkillCard(skill: skill, teal: teal),
      ],
    );
  }
}
