import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../model/admin_settings_model.dart';
import 'admin_retention_card.dart';
import 'admin_sheet_frame.dart';

/// تعديل مدة احتفاظ بالأيام. ترجع العدد الجديد، أو null إن أُغلقت.
Future<int?> showAdminRetentionSheet(
  BuildContext context, {
  required AdminRetention retention,
  required int? days,
}) => showAdminSheet<int>(
  context,
  (_) => AdminRetentionSheet(retention: retention, days: days),
);

class AdminRetentionSheet extends StatefulWidget {
  const AdminRetentionSheet({super.key, required this.retention, this.days});

  final AdminRetention retention;
  final int? days;

  @override
  State<AdminRetentionSheet> createState() => _AdminRetentionSheetState();
}

class _AdminRetentionSheetState extends State<AdminRetentionSheet> {
  late String _value = widget.days?.toString() ?? '';

  int? get _days {
    final days = int.tryParse(_value);
    if (days == null ||
        days < AdminRetention.minDays ||
        days > AdminRetention.maxDays) {
      return null;
    }
    return days;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final days = _days;
    return AdminSheetFrame(
      title: widget.retention.label(l10n),
      children: [
        AppLabeledTextField(
          label: l10n.adminRetentionField,
          initialValue: _value,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          helperText: l10n.adminRetentionHint,
          suffix: Padding(
            padding: const EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Center(
              widthFactor: 1,
              child: Text(l10n.adminRetentionSuffix),
            ),
          ),
          errorText: _value.isNotEmpty && days == null
              ? l10n.adminRetentionInvalid(
                  AdminRetention.minDays,
                  AdminRetention.maxDays,
                )
              : null,
          onChanged: (v) => setState(() => _value = v),
        ),
        AppPrimaryButton(
          label: l10n.adminSave,
          onPressed: days == null || days == widget.days
              ? null
              : () => Navigator.of(context).pop(days),
        ),
      ],
    );
  }
}
