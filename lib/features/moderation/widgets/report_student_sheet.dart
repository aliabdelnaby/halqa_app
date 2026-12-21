import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/student_report_model.dart';
import 'report_reason_text.dart';

/// لوحة «إبلاغ عن هذا الطالب». ترجع البلاغ، أو null إن أُغلقت.
Future<StudentReportModel?> showReportStudentSheet(
  BuildContext context, {
  required StudentGender gender,
}) => showModalBottomSheet<StudentReportModel>(
  context: context,
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  builder: (_) => ReportStudentSheet(gender: gender),
);

class ReportStudentSheet extends StatefulWidget {
  const ReportStudentSheet({super.key, required this.gender});

  final StudentGender gender;

  @override
  State<ReportStudentSheet> createState() => _ReportStudentSheetState();
}

class _ReportStudentSheetState extends State<ReportStudentSheet> {
  // السبب الأول مختار مسبقاً كما في التصميم.
  ReportReason _reason = ReportReason.inappropriateBehavior;
  final _note = TextEditingController();

  StudentReportModel get _report => StudentReportModel(
    reason: _reason,
    note: _reason == ReportReason.other ? _note.text.trim() : null,
  );

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final g = widget.gender.name;
    final margin = context.pageMargin;
    final report = _report;
    return SingleChildScrollView(
      // يرتفع المحتوى فوق لوحة المفاتيح عند كتابة السبب.
      padding: EdgeInsetsDirectional.fromSTEB(
        margin,
        0,
        margin,
        AppSpacing.xl + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Text(
                  l10n.studentReportAction(g),
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
              AppIconCircleButton(
                icon: Icons.close,
                tooltip: l10n.reportSheetClose,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
          RadioGroup<ReportReason>(
            groupValue: _reason,
            onChanged: (value) => setState(() => _reason = value ?? _reason),
            child: Column(
              spacing: AppSpacing.sm,
              children: [
                for (final reason in ReportReason.values)
                  RadioListTile<ReportReason>(
                    value: reason,
                    activeColor: colors.secondary,
                    tileColor: extra.purpleSoft,
                    selectedTileColor: extra.turquoiseSoft,
                    selected: reason == _reason,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppRadius.cardAll,
                      side: BorderSide(
                        color: reason == _reason
                            ? colors.secondary
                            : colors.surfaceContainerHighest,
                      ),
                    ),
                    title: Text(
                      reason.label(l10n),
                      style: Theme.of(context).textTheme.bodyLarge
                          ?.copyWith(color: colors.onSurface),
                    ),
                  ),
              ],
            ),
          ),
          if (_reason == ReportReason.other)
            TextField(
              controller: _note,
              autofocus: true,
              minLines: 2,
              maxLines: 4,
              maxLength: StudentReportModel.maxNoteLength,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(hintText: l10n.reportNoteHint(g)),
            ),
          FilledButton(
            onPressed: report.isValid
                ? () => Navigator.of(context).pop(report)
                : null,
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            child: Text(l10n.reportSubmit, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
