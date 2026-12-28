import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_reason_sheet.dart';
import '../../auth/model/registration_model.dart';
import '../model/rejection_reason_model.dart';
import 'rejection_reason_text.dart';

/// لوحة سفلية لاختيار سبب الرفض الإجباري. ترجع السبب، أو null إن أُغلقت.
Future<RejectionReasonModel?> showRejectRequestSheet(
  BuildContext context, {
  required StudentGender gender,
}) async {
  final l10n = context.l10n;
  final g = gender.name;
  final result = await showAppReasonSheet<RejectionReason>(
    context,
    title: l10n.rejectSheetTitle,
    subtitle: l10n.rejectSheetSubtitle(g),
    reasons: RejectionReason.values,
    labelOf: (reason) => reason.label(l10n),
    other: RejectionReason.other,
    noteHint: l10n.rejectSheetNoteHint(g),
    maxNoteLength: RejectionReasonModel.maxNoteLength,
    confirmLabel: l10n.rejectSheetConfirm,
  );
  return switch (result) {
    (final reason, final note) => RejectionReasonModel(
      reason: reason,
      note: note,
    ),
    null => null,
  };
}
