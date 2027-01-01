import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/profile_edit_model.dart';

/// «نبذة عني»: عنوان وعدّاد أحرف في نهايته، وحقل متعدد الأسطر.
class ProfileBioField extends StatefulWidget {
  const ProfileBioField({
    super.key,
    required this.initialText,
    required this.gender,
    required this.onChanged,
    this.errorText,
  });

  final String initialText;
  final StudentGender gender;
  final ValueChanged<String> onChanged;
  final String? errorText;

  @override
  State<ProfileBioField> createState() => _ProfileBioFieldState();
}

class _ProfileBioFieldState extends State<ProfileBioField> {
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.sm,
      children: [
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: Text(
                l10n.profileEditBio,
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            // العدّاد يتحدث مع الكتابة دون إعادة بناء الصفحة كلها.
            ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => Text(
                l10n.profileEditCounter(
                  _controller.text.characters.length,
                  ProfileEditModel.maxBioLength,
                ),
                style: text.labelLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
        TextField(
          controller: _controller,
          onChanged: widget.onChanged,
          minLines: 3,
          maxLines: 5,
          maxLength: ProfileEditModel.maxBioLength,
          keyboardType: TextInputType.multiline,
          textInputAction: TextInputAction.newline,
          style: text.bodyLarge?.copyWith(color: colors.onSurface),
          decoration: InputDecoration(
            hintText: l10n.profileEditBioHint(widget.gender.name),
            hintMaxLines: 2,
            counterText: '',
            errorText: widget.errorText,
            errorMaxLines: 2,
          ),
        ),
      ],
    );
  }
}
