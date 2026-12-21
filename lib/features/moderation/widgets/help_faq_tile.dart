import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';

/// سؤال شائع في مربع بنفسجي فاتح، والضغط يُظهر إجابته تحته أو يخفيها.
class HelpFaqTile extends StatefulWidget {
  const HelpFaqTile({
    super.key,
    required this.question,
    required this.answer,
    this.initiallyExpanded = false,
  });

  final String question;
  final String answer;
  final bool initiallyExpanded;

  @override
  State<HelpFaqTile> createState() => _HelpFaqTileState();
}

class _HelpFaqTileState extends State<HelpFaqTile> {
  late var _expanded = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Semantics(
      expanded: _expanded,
      child: Material(
        color: context.extraColors.purpleSoft,
        borderRadius: AppRadius.cardAll,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxl,
              vertical: AppSpacing.lg,
            ),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: AlignmentDirectional.topStart,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.xs,
                children: [
                  Text(
                    widget.question,
                    style: text.titleSmall?.copyWith(color: colors.onSurface),
                  ),
                  if (_expanded)
                    Text(
                      widget.answer,
                      style: text.bodySmall
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
