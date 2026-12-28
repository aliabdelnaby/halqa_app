import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_status_chip.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_model.dart';

/// «أهداف الجلسة» أعلى الشات: من يعلّم أولاً ثم الأهداف (للعرض فقط)،
/// مفتوحة عند الدخول وتُطوى بالضغط على العنوان.
class ChatGoalsCard extends StatefulWidget {
  const ChatGoalsCard({super.key, required this.session, required this.gender});

  final SessionModel session;
  final StudentGender gender;

  @override
  State<ChatGoalsCard> createState() => _ChatGoalsCardState();
}

class _ChatGoalsCardState extends State<ChatGoalsCard> {
  var _open = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final s = widget.session;
    final g = widget.gender.name;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(Icons.outlined_flag, color: colors.primary),
                  Expanded(
                    child: Text(
                      l10n.sessionChatGoals,
                      style: text.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  Icon(
                    _open ? Icons.expand_less : Icons.expand_more,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
          if (_open) ...[
            Divider(
              height: 1,
              indent: AppSpacing.lg,
              endIndent: AppSpacing.lg,
              color: colors.surfaceContainerHigh,
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      AppStatusChip(
                        label: s.iTeachFirst
                            ? l10n.sessionChatYouTeachFirst(g, s.firstSkill)
                            : l10n.sessionChatPeerTeachesFirst(g, s.firstSkill),
                        tone: AppChipTone.purple,
                      ),
                      AppStatusChip(
                        label: s.iTeachFirst
                            ? l10n.sessionChatThenYouLearn(g, s.secondSkill)
                            : l10n.sessionChatThenYouTeach(g, s.secondSkill),
                        tone: AppChipTone.teal,
                      ),
                    ],
                  ),
                  for (final goal in s.goals)
                    Row(
                      spacing: AppSpacing.sm,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: AppSizes.iconMd,
                          color: colors.onSurfaceVariant,
                        ),
                        Expanded(
                          child: Text(
                            goal,
                            style: text.bodyMedium?.copyWith(
                              color: colors.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
