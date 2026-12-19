import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

/// كل أنماط النصوص بعينة عربية وأرقام.
class DesignTextStyles extends StatelessWidget {
  const DesignTextStyles({super.key});

  // عينة ثابتة للمطوّر فقط (الصفحة مؤقتة ولا تظهر للمستخدم).
  static const String _sample = 'حلقة Halqa 0123456789';

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final styles = <String, TextStyle?>{
      'displayLarge': t.displayLarge, 'displayMedium': t.displayMedium,
      'headlineLarge': t.headlineLarge, 'headlineMedium': t.headlineMedium,
      'titleLarge': t.titleLarge, 'titleMedium': t.titleMedium,
      'titleSmall': t.titleSmall, 'bodyLarge': t.bodyLarge,
      'bodyMedium': t.bodyMedium, 'bodySmall': t.bodySmall,
      'labelLarge': t.labelLarge, 'labelMedium': t.labelMedium,
      'legalBody': AppTextStyles.legalBody,
      'bodySmallStrong': AppTextStyles.bodySmallStrong,
      'labelCairo': AppTextStyles.labelCairo,
      'brandWordmark': AppTextStyles.brandWordmark,
      'appBarTitle': AppTextStyles.appBarTitle,
      'brandSubtitle': AppTextStyles.brandSubtitle,
      'monoSmall': AppTextStyles.monoSmall, 'monoOtp': AppTextStyles.monoOtp,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.md,
      children: [
        for (final e in styles.entries)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(e.key, style: t.labelMedium),
              Text(_sample, style: e.value),
            ],
          ),
      ],
    );
  }
}
