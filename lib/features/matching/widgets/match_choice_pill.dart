import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// كبسولة اختيار في التطابقات (شرائح النوع ومواد التصفية) بلونين يحددهما
/// المستدعي، وحدود فاتحة لغير المختارة.
class MatchChoicePill extends StatelessWidget {
  const MatchChoicePill({
    super.key,
    required this.label,
    required this.selected,
    required this.background,
    required this.foreground,
    required this.onTap,
    this.icon,
    this.borderless = false,
  });

  final String label;
  final bool selected;
  final Color background;
  final Color foreground;
  final VoidCallback onTap;
  final IconData? icon;
  final bool borderless;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: background,
        shape: StadiumBorder(
          side: selected || borderless
              ? BorderSide.none
              : BorderSide(color: colors.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.iconButton),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              // نص واحد بأيقونة داخله يلتفّ في الشاشات الضيقة بدل التجاوز،
              // ويبقى سطراً واحداً في الشريط الأفقي.
              child: Text.rich(
                TextSpan(
                  children: [
                    if (icon != null) ...[
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Icon(
                          icon,
                          size: AppSizes.iconSm,
                          color: foreground,
                        ),
                      ),
                      const TextSpan(text: ' '),
                    ],
                    TextSpan(text: label),
                  ],
                ),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
