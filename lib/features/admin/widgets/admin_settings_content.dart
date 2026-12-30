import 'package:material_ui/material_ui.dart';

import '../../../shared/widgets/app_scroll_page.dart';
import '../model/admin_settings_model.dart';
import '../model/admin_subject_model.dart';
import 'admin_account_card.dart';
import 'admin_retention_card.dart';
import 'admin_subjects_card.dart';

/// تبويب الإعدادات: المواد، ومدد الاحتفاظ، والحساب. [enabled] false أثناء
/// حفظ تعديل.
class AdminSettingsContent extends StatelessWidget {
  const AdminSettingsContent({
    super.key,
    required this.settings,
    required this.enabled,
    required this.onAddSubject,
    required this.onEditSubject,
    required this.onSubjectActive,
    required this.onEditRetention,
    required this.onSignOut,
  });

  final AdminSettingsModel settings;
  final bool enabled;
  final VoidCallback onAddSubject;
  final ValueChanged<AdminSubjectModel> onEditSubject;
  final void Function(AdminSubjectModel subject, bool active) onSubjectActive;
  final ValueChanged<AdminRetention> onEditRetention;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return AppScrollPage(
      children: [
        AdminSubjectsCard(
          subjects: settings.subjects,
          enabled: enabled,
          onAdd: onAddSubject,
          onEdit: onEditSubject,
          onActiveChanged: onSubjectActive,
        ),
        AdminRetentionCard(
          retention: settings.retention,
          enabled: enabled,
          onEdit: onEditRetention,
        ),
        AdminAccountCard(
          name: settings.adminName,
          email: settings.adminEmail,
          onSignOut: onSignOut,
        ),
      ],
    );
  }
}
