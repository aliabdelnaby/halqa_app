import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../auth/model/registration_model.dart';
import '../model/student_public_profile_model.dart';
import 'exchange_how_card.dart';
import 'profile_skills_section.dart';
import 'student_activity_section.dart';
import 'public_profile_header_card.dart';

/// جسم الملف الشخصي بعد التحميل، وفي آخره زر إرسال طلب التبادل.
class PublicProfileContent extends StatelessWidget {
  const PublicProfileContent({
    super.key,
    required this.profile,
    required this.viewerGender,
    required this.onRequestExchange,
  });

  final StudentPublicProfileModel profile;

  /// جنس الطالب الذي يتصفح الملف، لصياغة القواعد والنص تحت الزر.
  final StudentGender viewerGender;
  final VoidCallback onRequestExchange;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return AppScrollPage(
      spacing: AppSpacing.xxl,
      children: [
        PublicProfileHeaderCard(profile: profile),
        ProfileSkillsSection(
          title: l10n.studentProfileTeachTitle,
          skills: profile.teaches,
        ),
        ProfileSkillsSection(
          title: l10n.studentProfileLearnTitle,
          skills: profile.learns,
          teal: true,
        ),
        StudentActivitySection(profile: profile),
        ExchangeHowCard(gender: viewerGender),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            AppPrimaryButton(
              label: l10n.sendExchangeRequest,
              onPressed: onRequestExchange,
            ),
            Text(
              l10n.studentProfileCtaCaption(viewerGender.name),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ],
        ),
      ],
    );
  }
}
