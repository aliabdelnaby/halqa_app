import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/widgets/app_reason_sheet.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_cancellation_model.dart';

/// لوحة سفلية لسبب إلغاء الجلسة الإجباري. ترجع السبب، أو null إن أُغلقت.
Future<SessionCancellationModel?> showCancelSessionSheet(
  BuildContext context, {
  required StudentGender gender,
}) async {
  final l10n = context.l10n;
  final g = gender.name;
  final result = await showAppReasonSheet<SessionCancelReason>(
    context,
    title: l10n.sessionCancelSheetTitle,
    subtitle: l10n.sessionCancelSheetSubtitle(g),
    reasons: const [
      SessionCancelReason.scheduleConflict,
      SessionCancelReason.emergency,
      SessionCancelReason.other,
    ],
    labelOf: (reason) => _label(reason, l10n),
    other: SessionCancelReason.other,
    noteHint: l10n.sessionCancelNoteHint(g),
    maxNoteLength: SessionCancellationModel.maxNoteLength,
    confirmLabel: l10n.sessionCancel,
  );
  return switch (result) {
    (final reason, final note) => SessionCancellationModel(
      reason: reason,
      note: note,
    ),
    null => null,
  };
}

String _label(SessionCancelReason reason, AppLocalizations l10n) =>
    switch (reason) {
      SessionCancelReason.scheduleConflict =>
        l10n.sessionCancelReasonScheduleConflict,
      SessionCancelReason.emergency => l10n.sessionCancelReasonEmergency,
      SessionCancelReason.other => l10n.sessionCancelReasonOther,
      SessionCancelReason.peerNoShow => l10n.sessionChatNoShowCancelled,
    };
