import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_labeled_text_field.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../../shared/widgets/app_primary_button.dart';
import '../../auth/model/registration_model.dart';
import '../../auth/model/student_profile_model.dart';
import '../model/admin_announcement_model.dart';
import '../viewmodel/admin_announcement_state.dart';
import 'admin_announcement_body_field.dart';
import 'admin_audience_card.dart';

/// يرسل الإعلان بعد التأكيد (والشاشة تعرض النتيجة).
typedef AdminAnnouncementSend = Future<void> Function(
  String title,
  String body,
);

/// «إرسال إعلان»: الفئة وعدد من سيصلهم، والعنوان والنص، وتنبيه، و«إرسال»
/// المعطّل حتى يُكتبا ويوجد من يصله.
class AdminAnnouncementForm extends StatefulWidget {
  const AdminAnnouncementForm({
    super.key,
    required this.state,
    required this.onGender,
    required this.onStage,
    required this.onRetryCount,
    required this.onSend,
  });

  final AdminAnnouncementState state;
  final ValueChanged<StudentGender?> onGender;
  final ValueChanged<EducationStage?> onStage;
  final VoidCallback onRetryCount;
  final AdminAnnouncementSend onSend;

  @override
  State<AdminAnnouncementForm> createState() => _AdminAnnouncementFormState();
}

class _AdminAnnouncementFormState extends State<AdminAnnouncementForm> {
  final _title = TextEditingController();
  final _body = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    super.dispose();
  }

  bool get _isComplete =>
      _title.text.trim().isNotEmpty && _body.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final state = widget.state;
    final idle = !state.isSending;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AdminAudienceCard(
          state: state,
          enabled: idle,
          onGender: widget.onGender,
          onStage: widget.onStage,
          onRetry: widget.onRetryCount,
        ),
        AppCard(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.lg,
            children: [
              AppLabeledTextField(
                label: l10n.adminAnnouncementTitleLabel,
                hint: l10n.adminAnnouncementTitleHint,
                controller: _title,
                enabled: idle,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(
                    AdminAnnouncementDraft.maxTitleLength,
                  ),
                ],
              ),
              AdminAnnouncementBodyField(controller: _body, enabled: idle),
            ],
          ),
        ),
        AppNoteCard(
          icon: Icons.campaign_outlined,
          text: l10n.adminAnnouncementNote,
        ),
        // الزر يتفعّل مع الكتابة دون إعادة بناء النموذج كله.
        ListenableBuilder(
          listenable: Listenable.merge([_title, _body]),
          builder: (context, _) => AppPrimaryButton(
            label: l10n.adminAnnouncementSend,
            isLoading: state.isSending,
            onPressed: _isComplete && (state.audienceCount ?? 0) > 0
                ? () => widget.onSend(_title.text, _body.text)
                : null,
          ),
        ),
      ],
    );
  }
}
