import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../data/admin_repository.dart';
import '../viewmodel/admin_reports_cubit.dart';
import '../viewmodel/admin_support_cubit.dart';
import '../widgets/admin_reports_section.dart';
import '../widgets/admin_support_section.dart';

/// تبويب «البلاغات والدعم» في واجهة المدير: بلاغات الطلاب أو طلبات الدعم.
/// [support] يفتحه على طلبات الدعم (من رئيسية المدير).
class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key, this.support = false});

  final bool support;

  @override
  State<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  late bool _support = widget.support;

  // التبويب يبقى حياً بين التنقلات، فالقسم يتبع الرابط الجديد.
  @override
  void didUpdateWidget(AdminReportsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.support != widget.support) _support = widget.support;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = context.read<AdminRepository>();
    final header = AppSegmentedTabs(
      outlined: true,
      labels: [l10n.adminSectionReports, l10n.adminSectionSupport],
      selectedIndex: _support ? 1 : 0,
      onChanged: (i) => setState(() => _support = i == 1),
    );
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AdminReportsCubit(repository)..load()),
        BlocProvider(create: (_) => AdminSupportCubit(repository)..load()),
      ],
      child: Scaffold(
        body: Column(
          children: [
            AppTopBar(title: l10n.adminReportsTitle, centerTitle: false),
            Expanded(
              child: _support
                  ? AdminSupportSection(header: header)
                  : AdminReportsSection(header: header),
            ),
          ],
        ),
      ),
    );
  }
}
