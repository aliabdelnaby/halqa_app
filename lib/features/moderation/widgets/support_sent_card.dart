import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_secondary_button.dart';
import '../../auth/model/registration_model.dart';

/// مكان النموذج بعد الإرسال: علامة صح، و«تم إرسال طلبك»، و«إرسال طلب آخر».
class SupportSentCard extends StatelessWidget {
  const SupportSentCard({
    super.key,
    required this.gender,
    required this.onSendAnother,
  });

  final StudentGender gender;
  final VoidCallback onSendAnother;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    return AppCard(
      elevated: true,
      borderColor: extra.success.withValues(alpha: 0.4),
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.md,
        children: [
          Container(
            width: AppSizes.avatarXl,
            height: AppSizes.avatarXl,
            decoration: BoxDecoration(
              color: extra.successContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_circle,
              size: AppSizes.iconLg,
              color: extra.onSuccessContainer,
            ),
          ),
          Text(
            l10n.helpSentTitle(gender.name),
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          Text(
            l10n.helpSentBody(gender.name),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox.shrink(),
          AppSecondaryButton(
            label: l10n.helpSendAnother,
            tone: AppSecondaryTone.purple,
            onPressed: onSendAnother,
          ),
        ],
      ),
    );
  }
}
