import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';

/// بطاقة التصميم: بيضاء بزاوية 24 وحدود فاتحة، وتقص محتواها على الزاوية.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.elevated = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  /// البطاقات البارزة (مثل بطاقة الصورة) تأخذ ظلاً أوضح.
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: padding,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.surfaceContainerHigh),
        boxShadow: elevated
            ? AppShadows.md(colors.shadow)
            : AppShadows.sm(colors.shadow),
      ),
      child: child,
    );
  }
}
