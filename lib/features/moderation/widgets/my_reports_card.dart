import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';
import 'support_report_tile.dart';

/// بطاقة «بلاغاتي» بالأحدث أولاً، أو «لا توجد بلاغات بعد».
class MyReportsCard extends StatelessWidget {
  const MyReportsCard({
    super.key,
    required this.reports,
    required this.gender,
    required this.now,
  });

  final List<SupportReportModel> reports;
  final StudentGender gender;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Text(
            l10n.helpMyReports,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: colors.onSurface),
          ),
          if (reports.isEmpty)
            AppNoResults(
              message: l10n.helpReportsEmpty,
              icon: Icons.inbox_outlined,
            )
          else
            for (final r in reports)
              SupportReportTile(
                key: ValueKey(r.id),
                report: r,
                gender: gender,
                now: now,
              ),
        ],
      ),
    );
  }
}
