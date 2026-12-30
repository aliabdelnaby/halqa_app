import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';

/// بطاقات الأرقام في صفوف من اثنتين بارتفاع متساوٍ في كل صف، حتى لا يختلف
/// ارتفاع البطاقتين حين يلتفّ وصف إحداهما.
class AdminStatGrid extends StatelessWidget {
  const AdminStatGrid({super.key, required this.tiles});

  final List<Widget> tiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.md,
      children: [
        for (var i = 0; i < tiles.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                Expanded(child: tiles[i]),
                Expanded(
                  child: i + 1 < tiles.length
                      ? tiles[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
