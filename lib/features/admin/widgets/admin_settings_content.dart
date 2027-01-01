import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_scroll_page.dart';
import '../../settings/viewmodel/settings_cubit.dart';
import '../../settings/widgets/language_sheet.dart';
import '../../settings/widgets/theme_sheet.dart';
import '../model/admin_settings_model.dart';
import 'admin_account_card.dart';
import 'admin_entry_card.dart';
import 'admin_retention_card.dart';
import 'admin_stat_icon.dart';
import 'admin_subjects_card.dart';

/// تبويب الإعدادات: ملخص المواد (يفتح صفحتها)، و«إرسال إعلان»، ومدد
/// الاحتفاظ، واللغة، والمظهر، والحساب.
/// [enabled] false أثناء حفظ مدة.
class AdminSettingsContent extends StatelessWidget {
  const AdminSettingsContent({
    super.key,
    required this.settings,
    required this.enabled,
    required this.onOpenSubjects,
    required this.onAnnounce,
    required this.onEditRetention,
    required this.onChangePassword,
    required this.onSignOut,
  });

  final AdminSettingsModel settings;
  final bool enabled;
  final VoidCallback onOpenSubjects;
  final VoidCallback onAnnounce;
  final ValueChanged<AdminRetention> onEditRetention;
  final VoidCallback onChangePassword;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final themeMode = context.select((SettingsCubit c) => c.state.themeMode);
    return AppScrollPage(
      children: [
        AdminSubjectsCard(subjects: settings.subjects, onOpen: onOpenSubjects),
        AdminEntryCard(
          icon: Icons.campaign_outlined,
          tone: AdminStatTone.teal,
          title: context.l10n.adminAnnouncementTitle,
          subtitle: context.l10n.adminAnnouncementEntry,
          onOpen: onAnnounce,
        ),
        AdminRetentionCard(
          retention: settings.retention,
          enabled: enabled,
          onEdit: onEditRetention,
        ),
        AdminEntryCard(
          icon: Icons.translate,
          tone: AdminStatTone.teal,
          title: context.l10n.settingsLanguage,
          subtitle: languageName(
            context,
            Localizations.localeOf(context).languageCode,
          ),
          onOpen: () => showLanguageSheet(context),
        ),
        AdminEntryCard(
          icon: themeModeIcon(themeMode),
          tone: AdminStatTone.purple,
          title: context.l10n.settingsTheme,
          subtitle: themeModeName(context, themeMode),
          onOpen: () => showThemeSheet(context),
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
