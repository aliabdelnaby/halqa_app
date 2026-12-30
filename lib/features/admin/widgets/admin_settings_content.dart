import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_scroll_page.dart';
import '../model/admin_settings_model.dart';
import 'admin_account_card.dart';
import 'admin_retention_card.dart';
import 'admin_subjects_card.dart';

/// تبويب الإعدادات: ملخص المواد (يفتح صفحتها)، ومدد الاحتفاظ، والحساب.
/// [enabled] false أثناء حفظ مدة.
class AdminSettingsContent extends StatelessWidget {
  const AdminSettingsContent({
    super.key,
    required this.settings,
    required this.enabled,
    required this.onOpenSubjects,
    required this.onEditRetention,
    required this.onChangePassword,
    required this.onSignOut,
  });

  final AdminSettingsModel settings;
  final bool enabled;
  final VoidCallback onOpenSubjects;
  final ValueChanged<AdminRetention> onEditRetention;
  final VoidCallback onChangePassword;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return AppScrollPage(
      children: [
        AdminSubjectsCard(subjects: settings.subjects, onOpen: onOpenSubjects),
        AdminRetentionCard(
          retention: settings.retention,
          enabled: enabled,
          onEdit: onEditRetention,
        ),
        AdminAccountCard(
          name: settings.adminName,
          email: settings.adminEmail,
          onChangePassword: onChangePassword,
          onSignOut: onSignOut,
        ),
      ],
    );
  }
}
