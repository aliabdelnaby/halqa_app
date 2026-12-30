import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../matching/widgets/match_choice_pill.dart';
import '../model/admin_report_chats_model.dart';

/// اختيار جلسة حين يكون بين الطرفين أكثر من جلسة: تاريخها (و«ملغاة»).
class AdminChatSessionPills extends StatelessWidget {
  const AdminChatSessionPills({
    super.key,
    required this.sessions,
    required this.selectedId,
    required this.onSelected,
  });

  final List<AdminChatSessionModel> sessions;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final s in sessions)
          MatchChoicePill(
            label: s.cancelled
                ? '${context.dayMonth(s.startsAt)} · '
                      '${context.l10n.adminChatCancelled}'
                : context.dayMonth(s.startsAt),
            selected: s.id == selectedId,
            background: s.id == selectedId
                ? colors.primary
                : colors.surfaceContainerLowest,
            foreground: s.id == selectedId
                ? colors.onPrimary
                : colors.onSurface,
            onTap: () => onSelected(s.id),
          ),
      ],
    );
  }
}
