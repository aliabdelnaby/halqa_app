import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/admin_student_details_model.dart';

/// رأس «بيانات الطالب» بتدرّج الهوية: الحروف، والاسم، واسم المستخدم، ثم
/// المرحلة والصف وتاريخ الانضمام والحالة (نشط أو موقوف).
class AdminStudentHeader extends StatelessWidget {
  const AdminStudentHeader({super.key, required this.details});

  final AdminStudentDetailsModel details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final extra = context.extraColors;
    final onCard = context.extraColors.onBrandGradient;
    final s = details.student;
    final stage = s.stage;
    final grade = s.grade;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        gradient: extra.brandGradient,
        borderRadius: AppRadius.cardAll,
        boxShadow: AppShadows.md(colors.shadow),
      ),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          AppAvatar(name: s.name, size: AppSizes.avatarXl, branded: true),
          Text(
            s.name,
            textAlign: TextAlign.center,
            style: text.headlineSmall?.copyWith(color: onCard),
          ),
          Text(
            '\u2066@${s.username}\u2069',
            style: text.bodyLarge?.copyWith(
              color: onCard.withValues(alpha: 0.85),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (stage != null && grade != null)
                _Pill(label: stage.gradeLine(l10n, grade, withPrefix: false)),
              _Pill(
                label: l10n.adminStudentJoined(
                  context.longDate(details.joinedAt),
                ),
              ),
              _Pill(
                label: s.suspended
                    ? l10n.adminReportSuspended
                    : l10n.adminStudentActive,
                background: s.suspended
                    ? colors.errorContainer
                    : extra.successContainer,
                foreground: s.suspended
                    ? colors.onErrorContainer
                    : extra.onSuccessContainer,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// كبسولة فوق التدرّج: بيضاء شفافة، أو بلون الحالة.
class _Pill extends StatelessWidget {
  const _Pill({required this.label, this.background, this.foreground});

  final String label;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final onCard = context.extraColors.onBrandGradient;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: background ?? onCard.withValues(alpha: 0.15),
        borderRadius: AppRadius.pillAll,
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelLarge
            ?.copyWith(color: foreground ?? onCard),
      ),
    );
  }
}
