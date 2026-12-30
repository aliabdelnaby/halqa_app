import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_reports_cubit.dart';
import '../viewmodel/admin_skill_reviews_cubit.dart';
import '../viewmodel/admin_support_cubit.dart';
import '../widgets/admin_reports_section.dart';
import '../widgets/admin_skill_reviews_section.dart';
import '../widgets/admin_support_section.dart';

/// أقسام تبويب «البلاغات والدعم»، واسمها في الرابط (`?section=`).
enum AdminReportsTab {
  reports,
  support,
  skills;

  static AdminReportsTab fromQuery(String? section) =>
      AdminReportsTab.values.asNameMap()[section] ?? AdminReportsTab.reports;
}

/// تبويب «البلاغات والدعم» في واجهة المدير: بلاغات الطلاب، وطلبات الدعم،
/// و«مهارات للمراجعة». [section] القسم الذي يُفتح عليه (من رئيسية المدير).
class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key, this.section = AdminReportsTab.reports});

  final AdminReportsTab section;

  @override
  State<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  late AdminReportsTab _section = widget.section;

  // التبويب يبقى حياً بين التنقلات، فالقسم يتبع الرابط الجديد.
  @override
  void didUpdateWidget(AdminReportsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.section != widget.section) _section = widget.section;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = context.read<AdminRepository>();
    final header = AppSegmentedTabs(
      outlined: true,
      labels: [
        l10n.adminSectionReports,
        l10n.adminSectionSupport,
        l10n.adminSectionSkills,
      ],
      selectedIndex: _section.index,
      onChanged: (i) => setState(() => _section = AdminReportsTab.values[i]),
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AdminReportsCubit(repository)..load()),
        BlocProvider(create: (_) => AdminSupportCubit(repository)..load()),
        BlocProvider(create: (_) => AdminSkillReviewsCubit(repository)..load()),
      ],
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(title: l10n.adminReportsTitle, centerTitle: false),
            Expanded(
              child: switch (_section) {
                AdminReportsTab.reports => AdminReportsSection(header: header),
                AdminReportsTab.support => AdminSupportSection(header: header),
                AdminReportsTab.skills => AdminSkillReviewsSection(
                  header: header,
                ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
