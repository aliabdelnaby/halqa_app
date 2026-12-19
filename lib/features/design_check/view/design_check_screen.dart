import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../widgets/design_color_swatches.dart';
import '../widgets/design_icons.dart';
import '../widgets/design_text_styles.dart';

/// صفحة مؤقتة للمطوّر: تعرض الألوان والخطوط والأيقونات للمقارنة بـ Figma.
/// تُحذف قبل الإطلاق.
class DesignCheckScreen extends StatelessWidget {
  const DesignCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.designCheckButton)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.pageMargin),
        children: const [
          DesignColorSwatches(),
          SizedBox(height: AppSpacing.xxl),
          DesignIcons(),
          SizedBox(height: AppSpacing.xxl),
          DesignTextStyles(),
        ],
      ),
    );
  }
}
