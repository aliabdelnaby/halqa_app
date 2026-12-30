import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/admin_announcement_model.dart';

/// حقل نص الإعلان متعدد الأسطر، وعدّاد الأحرف في نهاية سطر العنوان.
class AdminAnnouncementBodyField extends StatelessWidget {
  const AdminAnnouncementBodyField({
    super.key,
    required this.controller,
    required this.enabled,
  });

  final TextEditingController controller;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                l10n.adminAnnouncementBodyLabel,
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // العدّاد يتحدث مع الكتابة دون إعادة بناء النموذج كله.
            ListenableBuilder(
              listenable: controller,
              builder: (context, _) => Text(
                l10n.helpDetailsCounter(
                  controller.text.characters.length,
                  AdminAnnouncementDraft.maxBodyLength,
                ),
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
          ],
        ),
        TextField(
          controller: controller,
          enabled: enabled,
          minLines: 4,
          maxLines: 8,
          maxLength: AdminAnnouncementDraft.maxBodyLength,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            hintText: l10n.adminAnnouncementBodyHint,
            hintMaxLines: 2,
            counterText: '',
          ),
        ),
      ],
    );
  }
}
