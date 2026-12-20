import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import '../model/rejection_reason_model.dart';
import 'rejection_reason_text.dart';

/// لوحة سفلية لاختيار سبب الرفض الإجباري. ترجع السبب، أو null إن أُغلقت.
Future<RejectionReasonModel?> showRejectRequestSheet(
  BuildContext context, {
  required StudentGender gender,
}) => showModalBottomSheet<RejectionReasonModel>(
  context: context,
  // فوق شريط التنقل السفلي، حتى لا يغطي زر التأكيد.
  useRootNavigator: true,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (sheetContext) => _RejectRequestSheet(gender: gender),
);

class _RejectRequestSheet extends StatefulWidget {
  const _RejectRequestSheet({required this.gender});

  final StudentGender gender;

  @override
  State<_RejectRequestSheet> createState() => _RejectRequestSheetState();
}

class _RejectRequestSheetState extends State<_RejectRequestSheet> {
  // اختيار مؤقت داخل اللوحة فقط؛ لا يصل للـ Cubit إلا بعد التأكيد.
  RejectionReason? _reason;
  final _note = TextEditingController();

  RejectionReasonModel? get _result => switch (_reason) {
    final reason? => RejectionReasonModel(reason: reason, note: _note.text),
    null => null,
  };

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final g = widget.gender.name;
    final margin = context.pageMargin;
    final result = _result;
    return SafeArea(
      child: SingleChildScrollView(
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
            Text(
              l10n.rejectSheetTitle,
              style: text.titleLarge?.copyWith(color: colors.onSurface),
            ),
            Text(
              l10n.rejectSheetSubtitle(g),
              style: text.bodySmall?.copyWith(color: colors.onSurfaceVariant),
            ),
            RadioGroup<RejectionReason>(
              groupValue: _reason,
              onChanged: (value) => setState(() => _reason = value),
              child: Column(
                children: [
                  for (final reason in RejectionReason.values)
                    RadioListTile<RejectionReason>(
                      value: reason,
                      contentPadding: EdgeInsets.zero,
                      title: Text(reason.label(l10n)),
                    ),
                ],
              ),
            ),
            if (_reason == RejectionReason.other)
              TextField(
                controller: _note,
                autofocus: true,
                minLines: 2,
                maxLines: 4,
                maxLength: RejectionReasonModel.maxNoteLength,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: l10n.rejectSheetNoteHint(g),
                ),
              ),
            FilledButton(
              onPressed: result != null && result.isValid
                  ? () => Navigator.of(context).pop(result)
                  : null,
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
                foregroundColor: colors.onError,
              ),
              child: Text(l10n.rejectSheetConfirm, textAlign: TextAlign.center),
            ),
          ],
        ),
      ),
    );
  }
}
