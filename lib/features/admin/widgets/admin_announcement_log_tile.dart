import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/widgets/education_stage_text.dart';
import '../model/admin_announcement_model.dart';
import 'admin_expandable_text.dart';

/// إعلان مرسل: الفئة، والعنوان، والنص (يُفتح كاملاً)، وعدد من وصلهم ووقته.
class AdminAnnouncementLogTile extends StatelessWidget {
  const AdminAnnouncementLogTile({
    super.key,
    required this.record,
    required this.now,
  });

  final AdminAnnouncementRecord record;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final audience = record.audience;
    final gender = switch (audience.gender) {
      null => l10n.adminAudienceAll,
      StudentGender.male => l10n.adminAudienceMale,
      StudentGender.female => l10n.adminAudienceFemale,
    };
    final stage = audience.stage?.short(l10n) ?? l10n.adminAudienceAllStages;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              AppStatusChip(label: gender, tone: AppChipTone.purple),
              AppStatusChip(label: stage, tone: AppChipTone.teal),
            ],
          ),
          Text(
            record.title,
            style: text.titleSmall?.copyWith(color: colors.onSurface),
          ),
          AdminExpandableText(text: record.body, maxLines: 2),
          Text(
            l10n.adminAnnouncementLogReached(
              record.recipients,
              context.timeAgo(record.sentAt, now),
            ),
            style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
