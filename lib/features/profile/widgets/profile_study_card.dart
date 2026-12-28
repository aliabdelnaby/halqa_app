import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/student_account_model.dart';
import 'profile_edit_section.dart';
import 'profile_info_row.dart';

/// «البيانات الدراسية» للقراءة فقط، لأنها تحدد من يُطابَق معه الطالب. وتحتها
/// رابط التواصل مع الدعم لتغييرها.
class ProfileStudyCard extends StatelessWidget {
  const ProfileStudyCard({
    super.key,
    required this.account,
    required this.onContactSupport,
  });

  final StudentAccountModel account;
  final VoidCallback onContactSupport;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final lock = Icon(
      Icons.lock_outline,
      size: AppSizes.iconMd,
      color: colors.onSurfaceVariant,
    );
    final gender = account.gender;
    return ProfileEditSection(
      title: l10n.profileEditStudyTitle,
      subtitle: l10n.profileEditStudySubtitle,
      locked: true,
      children: [
        ProfileInfoRow(
          label: l10n.stageLabel,
          value: account.stage.title(l10n),
          trailing: lock,
        ),
        ProfileInfoRow(
          label: l10n.gradeLabel,
          value: l10n.gradeWithPrefix(
            account.stage.gradeName(l10n, account.grade),
          ),
          trailing: lock,
        ),
        InkWell(
          onTap: onContactSupport,
          borderRadius: AppRadius.inputAll,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
            child: Text.rich(
              TextSpan(
                text: '${l10n.profileEditStudyNote} ',
                children: [
                  TextSpan(
                    text: l10n.profileEditContactSupport(gender.name),
                    style: TextStyle(
                      color: colors.primary,
                      decoration: TextDecoration.underline,
                      decorationColor: colors.primary,
                    ),
                  ),
                ],
              ),
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ),
      ],
    );
  }
}
