import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';

/// الشريط الثابت أسفل التفاصيل: «إرسال طلب تبادل» ورابط الملف العام.
class MatchDetailsFooter extends StatelessWidget {
  const MatchDetailsFooter({
    super.key,
    required this.gender,
    required this.onRequest,
    required this.onViewProfile,
  });

  final StudentGender gender;
  final VoidCallback onRequest;
  final VoidCallback onViewProfile;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = context.l10n;
    final link = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: colors.primary,
      decoration: TextDecoration.underline,
      decorationColor: colors.primary,
    );
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          context.pageMargin,
          AppSpacing.lg,
          context.pageMargin,
          AppSpacing.sm,
        ),
        child: AppConstrainedContent(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.xs,
            children: [
              AppPrimaryButton(
                label: l10n.sendExchangeRequest,
                onPressed: onRequest,
              ),
              Center(
                child: InkWell(
                  onTap: onViewProfile,
                  borderRadius: AppRadius.inputAll,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.sm),
                    child: Text(
                      l10n.matchDetailsViewProfile(gender.name),
                      textAlign: TextAlign.center,
                      style: link,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
