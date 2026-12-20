import '../../../l10n/app_localizations.dart';
import '../model/rejection_reason_model.dart';

/// نص السبب الجاهز من الترجمة.
extension RejectionReasonText on RejectionReason {
  String label(AppLocalizations l10n) => switch (this) {
    RejectionReason.scheduleNotSuitable => l10n.rejectionReasonSchedule,
    RejectionReason.cannotTeachSkill => l10n.rejectionReasonCannotTeach,
    RejectionReason.skillNotNeeded => l10n.rejectionReasonNotNeeded,
    RejectionReason.other => l10n.rejectionReasonOther,
  };
}

/// السبب كما يظهر في البطاقة: نص الطالب مع «سبب آخر»، وإلا السبب الجاهز.
extension RejectionReasonModelText on RejectionReasonModel {
  String text(AppLocalizations l10n) => switch (note) {
    final written? when reason == RejectionReason.other => written,
    _ => reason.label(l10n),
  };
}
