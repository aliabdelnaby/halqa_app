import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_trust_note.dart';
import '../../auth/model/registration_model.dart';
import '../model/my_skill_model.dart';

/// «الدروس أو الوحدات» الاختياري: عنوان وعدّاد أحرف وحقل متعدد الأسطر،
/// وتحته تنبيه بعدم كتابة معلومات تواصل.
class SkillLessonsField extends StatefulWidget {
  const SkillLessonsField({
    super.key,
    required this.initialText,
    required this.hasContactInfo,
    required this.gender,
    required this.onChanged,
  });

  /// النص الحالي عند فتح التعديل.
  final String initialText;

  /// فيه رقم جوال أو رابط أو بريد.
  final bool hasContactInfo;
  final StudentGender gender;
  final ValueChanged<String> onChanged;

  @override
  State<SkillLessonsField> createState() => _SkillLessonsFieldState();
}

class _SkillLessonsFieldState extends State<SkillLessonsField> {
  late final _controller = TextEditingController(text: widget.initialText);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final muted = text.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: l10n.skillFormLessons,
                  children: [
                    TextSpan(text: ' ${l10n.skillFormOptional}', style: muted),
                  ],
                ),
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // العدّاد يتحدث مع الكتابة دون إعادة بناء النموذج كله.
            ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => Text(
                l10n.skillFormLessonsCounter(
                  _controller.text.characters.length,
                  MySkillModel.maxLessonsLength,
                ),
                style: muted,
              ),
            ),
          ],
        ),
        TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          minLines: 3,
          maxLines: 5,
          maxLength: MySkillModel.maxLessonsLength,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          decoration: InputDecoration(
            hintText: l10n.skillFormLessonsHint(widget.gender.name),
            hintMaxLines: 2,
            counterText: '',
            errorText: widget.hasContactInfo
                ? l10n.contactInfoFieldError
                : null,
            errorMaxLines: 2,
          ),
        ),
        AppTrustNote(
          text: l10n.skillFormPrivacyNote(widget.gender.name),
          center: false,
        ),
      ],
    );
  }
}
