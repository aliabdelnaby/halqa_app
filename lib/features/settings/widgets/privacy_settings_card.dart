import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_note_card.dart';
import 'settings_check_row.dart';
import 'settings_section_card.dart';

/// الخصوصية والأمان: ملاحظة استخدام الجنس، وقاعدة التقييمات الثابتة،
/// وخيار الظهور في نتائج التطابق.
class PrivacySettingsCard extends StatelessWidget {
  const PrivacySettingsCard({
    super.key,
    required this.showInMatching,
    required this.onShowInMatchingChanged,
  });

  final bool showInMatching;
  final ValueChanged<bool> onShowInMatchingChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return SettingsSectionCard(
      title: l10n.settingsPrivacyTitle,
      icon: Icons.shield,
      children: [
        AppNoteCard(
          icon: Icons.verified_user,
          text: l10n.settingsPrivacyNote,
          tone: AppNoteTone.success,
        ),
        // قاعدة منتج: التقييم لا يظهر إلا بعد إرسال الطرفين، فلا يُعطَّل.
        SettingsCheckRow(
          title: l10n.settingsRatingsAfterBoth,
          subtitle: l10n.settingsRatingsAfterBothHint,
          value: true,
          activeColor: colors.primary,
        ),
        SettingsCheckRow(
          title: l10n.settingsShowInMatching,
          subtitle: l10n.settingsShowInMatchingHint,
          value: showInMatching,
          onChanged: onShowInMatchingChanged,
        ),
      ],
    );
  }
}
