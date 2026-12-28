import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_section_title.dart';
import '../../../shared/widgets/app_segmented_tabs.dart';
import '../model/contact_target_model.dart';
import '../viewmodel/register_cubit.dart';
import 'contact_field.dart';

/// قسم وسيلة التحقق: تبويبا الجوال والبريد (حين تُفعَّل الوسيلتان)، والحقل،
/// وملاحظة الاستخدام.
class RegisterContactSection extends StatelessWidget {
  const RegisterContactSection({
    super.key,
    required this.controller,
    required this.onChannelChanged,
  });

  final TextEditingController controller;
  final ValueChanged<ContactChannel> onChannelChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final state = context.watch<RegisterCubit>().state;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        AppSectionTitle(
          text: l10n.registerVerificationSection,
          color: colors.secondary,
        ),
        if (appContactChannels.length > 1)
          AppSegmentedTabs(
            labels: [l10n.contactByPhone, l10n.contactByEmail],
            selectedIndex: state.channel.index,
            onChanged: state.isSubmitting
                ? (_) {}
                : (i) => onChannelChanged(ContactChannel.values[i]),
          ),
        ContactField(
          channel: state.channel,
          controller: controller,
          phoneLabel: l10n.contactByPhone,
          emailLabel: l10n.contactByEmail,
          enabled: !state.isSubmitting,
          textInputAction: TextInputAction.next,
        ),
        Text(
          l10n.contactUsageNote,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
