import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_danger_text_button.dart';
import '../../../shared/widgets/app_labeled_dropdown.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/admin_subject_model.dart';
import 'admin_sheet_frame.dart';

/// نتيجة لوحة المادة: حفظ [draft]، أو [delete] لحذف المادة المفتوحة.
typedef AdminSubjectSheetResult = ({AdminSubjectDraft? draft, bool delete});

/// «إضافة مادة» أو «تعديل المادة» ([subject] موجودة، وفيها «حذف المادة»).
/// ترجع null إن أُغلقت.
Future<AdminSubjectSheetResult?> showAdminSubjectSheet(
  BuildContext context, {
  AdminSubjectModel? subject,
}) => showAdminSheet<AdminSubjectSheetResult>(
  context,
  (_) => AdminSubjectSheet(subject: subject),
);

class AdminSubjectSheet extends StatefulWidget {
  const AdminSubjectSheet({super.key, this.subject});

  final AdminSubjectModel? subject;

  @override
  State<AdminSubjectSheet> createState() => _AdminSubjectSheetState();
}

class _AdminSubjectSheetState extends State<AdminSubjectSheet> {
  late String _title = widget.subject?.title ?? '';
  late String _titleEn = widget.subject?.titleEn ?? '';
  late AdminSubjectGroup _group =
      widget.subject?.group ?? AdminSubjectGroup.core;

  void _submit() {
    final en = _titleEn.trim();
    final AdminSubjectSheetResult result = (
      draft: (
        id: widget.subject?.id,
        title: _title.trim(),
        titleEn: en.isEmpty ? null : en,
        group: _group,
      ),
      delete: false,
    );
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final editing = widget.subject != null;
    return AdminSheetFrame(
      title: editing ? l10n.adminSubjectEdit : l10n.adminSubjectAdd,
      children: [
        AppLabeledTextField(
          label: l10n.adminSubjectTitleAr,
          hint: l10n.adminSubjectTitleArHint,
          initialValue: _title,
          maxLength: AdminSubjectModel.maxTitleLength,
          textInputAction: TextInputAction.next,
          onChanged: (v) => setState(() => _title = v),
        ),
        AppLabeledTextField(
          label: l10n.adminSubjectTitleEn,
          hint: l10n.adminSubjectTitleEnHint,
          initialValue: _titleEn,
          maxLength: AdminSubjectModel.maxTitleLength,
          textDirection: TextDirection.ltr,
          onChanged: (v) => setState(() => _titleEn = v),
        ),
        AppLabeledDropdown<AdminSubjectGroup>(
          label: l10n.adminSubjectGroup,
          hint: l10n.adminSubjectGroup,
          value: _group,
          onChanged: (g) => setState(() => _group = g),
          items: {
            AdminSubjectGroup.core: l10n.skillSubjectGroupCore,
            AdminSubjectGroup.elective: l10n.skillSubjectGroupElective,
          },
        ),
        AppPrimaryButton(
          label: editing
              ? l10n.adminSubjectSubmitSave
              : l10n.adminSubjectSubmitAdd,
          onPressed: _title.trim().isEmpty ? null : _submit,
        ),
        if (editing)
          AppDangerTextButton(
            label: l10n.adminSubjectDelete,
            icon: Icons.delete_outline,
            onPressed: () =>
                Navigator.of(context)
                    .pop<AdminSubjectSheetResult>((draft: null, delete: true)),
          ),
      ],
    );
  }
}
