import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/phone_dialer.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';

/// «تحتاج مساعدة عاجلة؟» بالأحمر: تنبيه أن حلقة ليست خدمة طوارئ، وزر
/// الاتصال بخط مساندة الطفل.
class UrgentHelpCard extends StatelessWidget {
  const UrgentHelpCard({super.key, required this.gender});

  final StudentGender gender;

  Future<void> _call(BuildContext context) async {
    const number = SupportReportModel.childHelpline;
    final message = context.l10n.helpCallFailed(gender.name, number);
    if (!await dialPhoneNumber(number) && context.mounted) {
      showAppSnackBar(context, message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    const number = SupportReportModel.childHelpline;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: colors.errorContainer.withValues(alpha: 0.5),
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.error.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(Icons.emergency, size: AppSizes.iconLg, color: colors.error),
              Expanded(
                child: Text(
                  l10n.helpUrgentTitle(gender.name),
                  style: text.titleMedium
                      ?.copyWith(color: colors.onErrorContainer),
                ),
              ),
            ],
          ),
          Text(
            l10n.helpUrgentBody(gender.name),
            style: text.bodySmall?.copyWith(color: colors.onErrorContainer),
          ),
          FilledButton.icon(
            onPressed: () => _call(context),
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
              shape: const StadiumBorder(),
            ),
            icon: const Icon(Icons.call, size: AppSizes.iconMd),
            label: Text(
              l10n.helpCallHelpline(gender.name, number),
              textAlign: TextAlign.center,
            ),
          ),
          Text(
            l10n.helpHelplineNote,
            textAlign: TextAlign.center,
            style: text.labelLarge?.copyWith(color: colors.error),
          ),
        ],
      ),
    );
  }
}
