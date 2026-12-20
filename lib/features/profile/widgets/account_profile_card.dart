import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/student_account_model.dart';
import 'account_stat_tile.dart';

/// بطاقة الحساب: الصورة والاسم وشارة التوثيق، والصف والمدرسة، والإحصائيات.
class AccountProfileCard extends StatelessWidget {
  const AccountProfileCard({super.key, required this.account});

  final StudentAccountModel account;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final rating = account.rating;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.sm,
        children: [
          AppAvatar(name: account.displayName, size: AppSizes.avatarXl),
          const SizedBox(height: AppSpacing.xs),
          Text.rich(
            TextSpan(
              text: account.displayName,
              children: [
                if (account.isVerified)
                  WidgetSpan(
                    alignment: PlaceholderAlignment.middle,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: AppSpacing.xs,
                      ),
                      child: Icon(
                        Icons.verified,
                        size: AppSizes.iconMd,
                        color: colors.secondary,
                        semanticLabel: l10n.accountVerified,
                      ),
                    ),
                  ),
              ],
            ),
            textAlign: TextAlign.center,
            style: text.headlineLarge?.copyWith(color: colors.onSurface),
          ),
          Text(
            account.stage.gradeLine(l10n, account.grade),
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          Text(
            l10n.accountSchoolLine(
              account.schoolName ?? l10n.accountSchoolNotSet,
            ),
            textAlign: TextAlign.center,
            style: text.labelLarge?.copyWith(color: colors.onSurface),
          ),
          Divider(height: AppSpacing.xl, color: colors.surfaceContainerHigh),
          // IntrinsicHeight حتى تبقى المربعات الثلاثة بارتفاع واحد.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.sm,
              children: [
                Expanded(
                  child: AccountStatTile(
                    value: '${account.exchangesCount}',
                    label: l10n.accountStatExchanges,
                    background: extra.purpleSoft,
                    valueColor: colors.primary,
                  ),
                ),
                Expanded(
                  child: AccountStatTile(
                    value: '${account.achievementPoints}',
                    label: l10n.accountStatPoints,
                    background: extra.turquoiseSoft,
                    valueColor: colors.secondary,
                  ),
                ),
                Expanded(
                  child: AccountStatTile(
                    value: rating == null
                        ? '-'
                        : NumberFormat('0.0', locale).format(rating),
                    label: l10n.accountStatRating,
                    background: extra.purpleSoft,
                    valueColor: colors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
