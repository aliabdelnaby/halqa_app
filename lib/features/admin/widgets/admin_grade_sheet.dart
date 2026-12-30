import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/student_profile_model.dart';
import '../../auth/widgets/stage_grade_fields.dart';
import 'admin_sheet_frame.dart';

/// المرحلة والصف المختاران في لوحة التعديل.
typedef AdminGradeChoice = ({EducationStage stage, int grade});

/// «تعديل المرحلة والصف». ترجع null إن أُغلقت دون حفظ.
Future<AdminGradeChoice?> showAdminGradeSheet(
  BuildContext context, {
  required EducationStage? stage,
  required int? grade,
}) => showAdminSheet<AdminGradeChoice>(
  context,
  (_) => AdminGradeSheet(stage: stage, grade: grade),
);

class AdminGradeSheet extends StatefulWidget {
  const AdminGradeSheet({super.key, this.stage, this.grade});

  final EducationStage? stage;
  final int? grade;

  @override
  State<AdminGradeSheet> createState() => _AdminGradeSheetState();
}

class _AdminGradeSheetState extends State<AdminGradeSheet> {
  late EducationStage? _stage = widget.stage;
  late int? _grade = widget.grade;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stage = _stage;
    final grade = _grade;
    final changed = stage != widget.stage || grade != widget.grade;
    return AdminSheetFrame(
      title: l10n.adminEditGrade,
      children: [
        StageGradeFields(
          stage: stage,
          grade: grade,
          // الصف يُختار من جديد مع كل مرحلة لأن عدد الصفوف يختلف.
          onStageChanged: (s) => setState(() {
            _stage = s;
            _grade = null;
          }),
          onGradeChanged: (g) => setState(() => _grade = g),
        ),
        AppPrimaryButton(
          label: l10n.adminSave,
          onPressed: stage != null && grade != null && changed
              ? () => Navigator.of(context).pop((stage: stage, grade: grade))
              : null,
        ),
      ],
    );
  }
}
