import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';

/// أزرار الجلسة القادمة: المفصّلة بزرّي دخول الغرفة والإنهاء والتقييم،
/// والمختصرة بزر دخول واحد بعرض كامل.
class SessionActions extends StatelessWidget {
  const SessionActions({
    super.key,
    required this.detailed,
    required this.onJoin,
    required this.onFinish,
  });

  final bool detailed;
  final VoidCallback onJoin;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final tealStyle = FilledButton.styleFrom(
      backgroundColor: colors.secondary,
      foregroundColor: colors.onSecondary,
    );
    if (!detailed) {
      return FilledButton(
        onPressed: onJoin,
        style: tealStyle,
        child: Text(l10n.sessionJoin, textAlign: TextAlign.center),
      );
    }
    return Row(
      spacing: AppSpacing.md,
      children: [
        Expanded(
          child: FilledButton(
            onPressed: onJoin,
            style: tealStyle,
            child: Text(l10n.sessionEnterRoom, textAlign: TextAlign.center),
          ),
        ),
        Expanded(
          child: FilledButton(
            onPressed: onFinish,
            child: Text(l10n.sessionFinishAndRate, textAlign: TextAlign.center),
          ),
        ),
      ],
    );
  }
}
