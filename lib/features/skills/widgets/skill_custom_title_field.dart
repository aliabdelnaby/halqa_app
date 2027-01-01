import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/skill_subject_model.dart';

/// «اسم المهارة» الإلزامي بعد اختيار «أخرى»: عنوان وعدّاد وحقل، وتنبيه بأن
/// المهارة الجديدة تُراجَع. خطأ الفراغ يظهر بعد أن يلمس الطالب الحقل.
class SkillCustomTitleField extends StatefulWidget {
  const SkillCustomTitleField({
    super.key,
    required this.initialText,
    required this.isTaken,
    required this.hasContactInfo,
    required this.existingSubject,
    required this.onUseExisting,
    required this.gender,
    required this.onChanged,
  });

  final String initialText;

  /// الاسم مضاف مسبقاً في مهاراته.
  final bool isTaken;

  /// فيه رقم جوال أو رابط أو بريد.
  final bool hasContactInfo;

  /// مادة في القائمة بالاسم نفسه، وزر يختارها بمعرّفها.
  final SkillSubjectModel? existingSubject;
  final ValueChanged<String> onUseExisting;
  final StudentGender gender;
  final ValueChanged<String> onChanged;

  @override
  State<SkillCustomTitleField> createState() => _SkillCustomTitleFieldState();
}

class _SkillCustomTitleFieldState extends State<SkillCustomTitleField> {
  late final _controller = TextEditingController(text: widget.initialText);
  final _focus = FocusNode();
  bool _touched = false;

  @override
  void initState() {
    super.initState();
    // يُعدّ ملموساً عند مغادرته، حتى لا يظهر الخطأ قبل أن يبدأ الكتابة.
    _focus.addListener(() {
      if (!_focus.hasFocus && !_touched) setState(() => _touched = true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  String? _error(BuildContext context) {
    final l10n = context.l10n;
    if (widget.isTaken) return l10n.skillFormCustomTitleTaken;
    if (widget.existingSubject case final s?) {
      return l10n.skillFormSubjectExists(widget.gender.name, s.title);
    }
    if (widget.hasContactInfo) return l10n.contactInfoFieldError;
    if (_touched && _controller.text.trim().isEmpty) {
      return l10n.skillFormCustomTitleRequired(widget.gender.name);
    }
    return null;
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
                  text: l10n.skillFormCustomTitle,
                  children: [
                    TextSpan(
                      text: ' *',
                      style: TextStyle(color: colors.error),
                    ),
                  ],
                ),
                style: text.labelLarge?.copyWith(color: colors.onSurface),
              ),
            ),
            ListenableBuilder(
              listenable: _controller,
              builder: (context, _) => Text(
                l10n.skillFormLessonsCounter(
                  _controller.text.characters.length,
                  SkillSubjectModel.maxCustomTitleLength,
                ),
                style: muted,
              ),
            ),
          ],
        ),
        TextField(
          controller: _controller,
          focusNode: _focus,
          maxLength: SkillSubjectModel.maxCustomTitleLength,
          textInputAction: TextInputAction.next,
          onChanged: (value) {
            if (!_touched) setState(() => _touched = true);
            widget.onChanged(value);
          },
          decoration: InputDecoration(
            hintText: l10n.skillFormCustomTitleHint,
            errorText: _error(context),
            errorMaxLines: 2,
            counterText: '',
            constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
          ),
        ),
        if (widget.existingSubject case final s?)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () => widget.onUseExisting(s.id),
              child: Text(l10n.skillFormUseSubject),
            ),
          ),
        Text(l10n.skillFormCustomReviewNote, style: muted),
      ],
    );
  }
}
