import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/admin_support_request_model.dart';
import 'admin_sheet_frame.dart';

/// «حل الطلب» برد اختياري. ترجع null إن أُغلقت، ونصاً فارغاً بلا رد.
Future<String?> showAdminResolveSheet(BuildContext context) =>
    showAdminSheet<String>(context, (_) => const AdminResolveSheet());

class AdminResolveSheet extends StatefulWidget {
  const AdminResolveSheet({super.key});

  @override
  State<AdminResolveSheet> createState() => _AdminResolveSheetState();
}

class _AdminResolveSheetState extends State<AdminResolveSheet> {
  final _reply = TextEditingController();

  @override
  void dispose() {
    _reply.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return AdminSheetFrame(
      title: l10n.adminResolveTitle,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.sm,
          children: [
            Text(
              l10n.adminResolveReplyLabel,
              style: text.labelLarge?.copyWith(color: colors.onSurface),
            ),
            TextField(
              controller: _reply,
              minLines: 3,
              maxLines: 5,
              maxLength: AdminSupportRequestModel.maxReplyLength,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.newline,
              decoration: InputDecoration(
                hintText: l10n.adminResolveReplyHint,
                hintMaxLines: 2,
              ),
            ),
          ],
        ),
        AppPrimaryButton(
          label: l10n.adminSupportResolve,
          onPressed: () => Navigator.of(context).pop(_reply.text.trim()),
        ),
      ],
    );
  }
}
