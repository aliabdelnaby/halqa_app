import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_confirm_dialog.dart';

/// الإيقاف يلغي الجلسات ويُخرج الطالب فيحتاج تأكيداً، وإلغاؤه لا يحتاج.
/// يرجع true إن كان المطلوب إلغاء الإيقاف أو أكّد المدير.
Future<bool> confirmAdminSuspension(
  BuildContext context, {
  required bool suspended,
  required String? username,
}) async {
  if (suspended) return true;
  final l10n = context.l10n;
  return showAppConfirmDialog(
    context,
    title: l10n.adminSuspendConfirmTitle('@${username ?? ''}'),
    body: l10n.adminSuspendConfirmBody,
    cancelLabel: l10n.adminSuspendCancel,
    confirmLabel: l10n.adminReportSuspend,
  );
}
