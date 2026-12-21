import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';

/// حقل «التفاصيل» متعدد الأسطر، وعدّاد الأحرف في نهاية سطر العنوان.
class SupportDetailsField extends StatelessWidget {
  const SupportDetailsField({
    super.key,
    required this.controller,
    required this.gender,
  });

  final TextEditingController controller;
  final StudentGender gender;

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
                l10n.helpDetailsLabel,
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // العدّاد يتحدث مع الكتابة دون إعادة بناء النموذج كله.
            ListenableBuilder(
              listenable: controller,
              builder: (context, _) => Text(
                l10n.helpDetailsCounter(
                  controller.text.characters.length,
                  SupportReportModel.maxDetailsLength,
                ),
                style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
              ),
            ),
          ],
        ),
        TextField(
          controller: controller,
          minLines: 3,
          maxLines: 5,
          maxLength: SupportReportModel.maxDetailsLength,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            hintText: l10n.helpDetailsHint(gender.name),
            hintMaxLines: 2,
            counterText: '',
          ),
        ),
      ],
    );
  }
}
