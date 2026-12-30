import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../core/utils/load_status.dart';
import '../model/admin_announcement_model.dart';
import 'admin_announcement_log_tile.dart';

/// «الإعلانات السابقة» تحت نموذج الإرسال، الأحدث أولاً. عند الفشل سطر
/// بإعادة المحاولة، فلا يتعطل الإرسال بسببه.
class AdminAnnouncementLog extends StatelessWidget {
  const AdminAnnouncementLog({
    super.key,
    required this.status,
    required this.log,
    required this.onRetry,
  });

  final LoadStatus status;
  final List<AdminAnnouncementRecord> log;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final muted = text.bodyMedium?.copyWith(color: colors.onSurfaceVariant);
    final now = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        Text(
          l10n.adminAnnouncementLogTitle,
          style: text.titleMedium?.copyWith(color: colors.onSurface),
        ),
        switch (status) {
          LoadStatus.failure => Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            children: [
              Text(l10n.adminAnnouncementLogFailed, style: muted),
              TextButton(onPressed: onRetry, child: Text(l10n.retry)),
            ],
          ),
          LoadStatus.success when log.isEmpty => Text(
            l10n.adminAnnouncementLogEmpty,
            style: muted,
          ),
          LoadStatus.success => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              for (final r in log) AdminAnnouncementLogTile(record: r, now: now),
            ],
          ),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ],
    );
  }
}
