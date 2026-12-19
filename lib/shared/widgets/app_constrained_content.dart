import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_breakpoints.dart';

/// يحصر محتوى الشاشة في عرض أقصى ويضعه في المنتصف، فلا يتمدد على التابلت.
/// على الهاتف يأخذ العرض كاملاً لأن الشاشة أضيق من الحد.
class AppConstrainedContent extends StatelessWidget {
  const AppConstrainedContent({
    super.key,
    required this.child,
    this.maxWidth = AppBreakpoints.narrowContent,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => Align(
        alignment: Alignment.topCenter,
        // عرض ثابت (لا «حتى») حتى لا ينكمش المحتوى القصير لعرض أبنائه،
        // والارتفاع كامل إن كان محدوداً، ويُترك حراً داخل التمرير.
        child: SizedBox(
          width: math.min(maxWidth, constraints.maxWidth),
          height: constraints.hasBoundedHeight ? constraints.maxHeight : null,
          child: child,
        ),
      ),
    );
  }
}
