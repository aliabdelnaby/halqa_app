import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_coming_soon_view.dart';
import '../../../shared/widgets/app_top_bar.dart';

/// أقسام واجهة المدير التي لم تُبنَ بعد.
enum AdminSection { students, settings }

/// تبويب مدير مؤقت بعنوانه و«قريبًا».
// TODO(admin): يُستبدل بشاشة الطلاب ثم المواد والإعدادات عند بنائهما.
class AdminPlaceholderScreen extends StatelessWidget {
  const AdminPlaceholderScreen({super.key, required this.section});

  final AdminSection section;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: switch (section) {
              AdminSection.students => l10n.adminNavStudents,
              AdminSection.settings => l10n.adminNavSettings,
            },
          ),
          const Expanded(child: AppComingSoonView()),
        ],
      ),
    );
  }
}
