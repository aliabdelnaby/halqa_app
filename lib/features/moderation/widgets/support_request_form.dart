import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_dropdown.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';
import '../model/support_report_model.dart';
import 'support_details_field.dart';
import 'support_report_text.dart';

/// يرسل النموذج بعد اكتماله (والشاشة تعرض رسالة إن فشل).
typedef SupportSubmit =
    Future<void> Function(
      SupportRequestType type,
      String subject,
      String details,
    );

/// «تواصل مع فريق الدعم»: نوع الطلب، والموضوع، والتفاصيل، وتنبيه الخصوصية،
/// و«إرسال» المعطّل حتى يُكتب الموضوع والتفاصيل.
class SupportRequestForm extends StatefulWidget {
  const SupportRequestForm({
    super.key,
    required this.gender,
    required this.isSending,
    required this.onSubmit,
  });

  final StudentGender gender;
  final bool isSending;
  final SupportSubmit onSubmit;

  @override
  State<SupportRequestForm> createState() => _SupportRequestFormState();
}

class _SupportRequestFormState extends State<SupportRequestForm> {
  final _subject = TextEditingController();
  final _details = TextEditingController();
  var _type = SupportRequestType.reportStudent;

  @override
  void dispose() {
    _subject.dispose();
    _details.dispose();
    super.dispose();
  }

  bool get _isComplete =>
      _subject.text.trim().isNotEmpty && _details.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final g = widget.gender.name;
    final muted = text.bodySmall?.copyWith(color: colors.onSurfaceVariant);
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(
                Icons.support_agent,
                size: AppSizes.iconMd,
                color: colors.primary,
              ),
              Expanded(
                child: Text(
                  l10n.helpSupportTitle(g),
                  style: text.titleMedium?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          Text(l10n.helpSupportBody(g), style: muted),
          AppLabeledDropdown<SupportRequestType>(
            label: l10n.helpRequestType,
            hint: l10n.helpRequestType,
            items: {
              for (final t in SupportRequestType.values)
                t: t.label(l10n, widget.gender),
            },
            value: _type,
            onChanged: (t) => setState(() => _type = t),
          ),
          AppLabeledTextField(
            label: l10n.helpSubjectLabel,
            hint: l10n.helpSubjectHint(g),
            controller: _subject,
            textInputAction: TextInputAction.next,
            inputFormatters: [
              LengthLimitingTextInputFormatter(
                SupportReportModel.maxSubjectLength,
              ),
            ],
          ),
          SupportDetailsField(controller: _details, gender: widget.gender),
          AppNoteCard(icon: Icons.shield_outlined, text: l10n.helpPrivacyNote(g)),
          // الزر يتفعّل مع الكتابة دون إعادة بناء النموذج كله.
          ListenableBuilder(
            listenable: Listenable.merge([_subject, _details]),
            builder: (context, _) => AppPrimaryButton(
              label: l10n.helpSend,
              isLoading: widget.isSending,
              onPressed: _isComplete
                  ? () => widget.onSubmit(_type, _subject.text, _details.text)
                  : null,
            ),
          ),
          Text(l10n.helpSendNote(g), textAlign: TextAlign.center, style: muted),
        ],
      ),
    );
  }
}
