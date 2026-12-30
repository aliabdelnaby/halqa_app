import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_trailing_row.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../../profile/model/student_account_model.dart';
import 'home_skill_group.dart';

/// بطاقة الترحيب: الطالب وصفّه وعدد طلباته، ومهاراته التي يعلّمها ويتعلمها.
class HomeWelcomeCard extends StatelessWidget {
  const HomeWelcomeCard({super.key, required this.account});

  final StudentAccountModel account;

  /// الاسم الأول والأخير فقط في الترحيب، كما في التصميم.
  String get _shortName {
    final parts = account.displayName.split(' ');
    return parts.length > 2
        ? '${parts.first} ${parts.last}'
        : account.displayName;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              AppAvatar(name: account.displayName, size: AppSizes.avatarMd),
              Expanded(
                child: AppTrailingRow(
                  leading: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.homeGreeting(_shortName),
                        style: text.headlineMedium?.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      Text(
                        account.stage.gradeLine(l10n, account.grade),
                        style: text.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  trailing: account.incomingRequestsCount > 0
                      ? AppStatusChip(
                          label: l10n.homeRequestsCount(
                            account.incomingRequestsCount,
                          ),
                          tone: AppChipTone.warning,
                        )
                      : null,
                ),
              ),
            ],
          ),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          // IntrinsicHeight حتى يبقى العمودان بارتفاع واحد مهما التفّت الوسوم.
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.lg,
              children: [
                Expanded(
                  child: HomeSkillGroup(
                    label: l10n.homeCanTeach,
                    skills: account.teachSkills,
                    tone: AppChipTone.purple,
                  ),
                ),
                Expanded(
                  child: HomeSkillGroup(
                    label: l10n.homeWantToLearn,
                    skills: account.learnSkills,
                    tone: AppChipTone.teal,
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
