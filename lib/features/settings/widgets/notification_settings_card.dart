import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../model/account_preferences_model.dart';
import 'settings_check_row.dart';
import 'settings_section_card.dart';

/// تفضيلات الإشعارات: التطابق، والطلبات، وتذكير الجلسات.
class NotificationSettingsCard extends StatelessWidget {
  const NotificationSettingsCard({
    super.key,
    required this.preferences,
    required this.onChanged,
  });

  final AccountPreferencesModel preferences;
  final ValueChanged<AccountPreferencesModel> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = preferences;
    return SettingsSectionCard(
      title: l10n.settingsNotificationsTitle,
      icon: Icons.notifications_active,
      iconColor: Theme.of(context).colorScheme.secondary,
      children: [
        SettingsCheckRow(
          title: l10n.settingsNotifyMatches,
          subtitle: l10n.settingsNotifyMatchesHint,
          value: p.notifyMatches,
          onChanged: (v) => onChanged(p.copyWith(notifyMatches: v)),
        ),
        SettingsCheckRow(
          title: l10n.settingsNotifyRequests,
          subtitle: l10n.settingsNotifyRequestsHint,
          value: p.notifyRequests,
          onChanged: (v) => onChanged(p.copyWith(notifyRequests: v)),
        ),
        SettingsCheckRow(
          title: l10n.settingsNotifySessions,
          subtitle: l10n.settingsNotifySessionsHint,
          value: p.notifySessions,
          onChanged: (v) => onChanged(p.copyWith(notifySessions: v)),
        ),
      ],
    );
  }
}
