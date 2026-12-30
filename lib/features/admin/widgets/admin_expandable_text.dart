import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// نص طويل يظهر منه [maxLines] أسطر برابط «عرض المزيد»، ويُفتح كاملاً.
/// الرابط لا يظهر إن كان النص قصيراً.
class AdminExpandableText extends StatefulWidget {
  const AdminExpandableText({super.key, required this.text, this.maxLines = 3});

  final String text;
  final int maxLines;

  @override
  State<AdminExpandableText> createState() => _AdminExpandableTextState();
}

class _AdminExpandableTextState extends State<AdminExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final style = text.bodyMedium?.copyWith(color: colors.onSurfaceVariant);
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: widget.maxLines,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;
        painter.dispose();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.text,
              maxLines: _expanded ? null : widget.maxLines,
              overflow: _expanded ? null : TextOverflow.ellipsis,
              style: style,
            ),
            if (overflows || _expanded)
              InkWell(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Text(
                  _expanded
                      ? context.l10n.adminSupportShowLess
                      : context.l10n.adminSupportShowMore,
                  style: text.labelLarge?.copyWith(color: colors.primary),
                ),
              ),
          ],
        );
      },
    );
  }
}
