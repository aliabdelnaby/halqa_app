import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';

/// بطاقات الأرقام في صفوف من [columns] بارتفاع متساوٍ في كل صف، حتى لا يختلف
/// ارتفاع البطاقات حين يلتفّ وصف إحداها. في الشاشة الضيقة أو الخط المكبّر
/// يقل عدد الأعمدة حتى لا تضيق البطاقة عن نصها.
class AdminStatGrid extends StatelessWidget {
  const AdminStatGrid({
    super.key,
    required this.tiles,
    this.columns = 2,
    this.minWidthFactor = 1,
  });

  final List<Widget> tiles;
  final int columns;

  /// نسبة من أقل عرض للبطاقة، أصغر للبطاقات الصغيرة (مثل أرقام الطالب).
  final double minWidthFactor;

  @override
  Widget build(BuildContext context) {
    final minWidth = MediaQuery.textScalerOf(context)
        .scale(AppSizes.adminStatMinWidth * minWidthFactor);
    return LayoutBuilder(
      builder: (context, constraints) {
        final fit = (constraints.maxWidth / minWidth).floor().clamp(1, columns);
        return Column(
          spacing: AppSpacing.md,
          children: [
            for (var i = 0; i < tiles.length; i += fit)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.md,
                  children: [
                    for (var j = i; j < i + fit; j++)
                      Expanded(
                        child: j < tiles.length
                            ? tiles[j]
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
