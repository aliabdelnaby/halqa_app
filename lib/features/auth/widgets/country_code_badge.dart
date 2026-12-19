import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../model/country_dial_code_model.dart';

/// مفتاح الدولة الثابت بجانب حقل الجوال: العلم والمفتاح، بلا اختيار
/// لأن التطبيق موجّه للسعودية وحدها.
class CountryCodeBadge extends StatelessWidget {
  const CountryCodeBadge({super.key, this.country = appCountryDialCode});

  final CountryDialCodeModel country;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelLarge?.copyWith(
      color: colors.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    return Container(
      constraints: const BoxConstraints(minHeight: AppSizes.inputHeight),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: AppRadius.inputAll,
        border: Border.all(color: colors.outlineVariant),
      ),
      // العلم ثم المفتاح من اليسار في اللغتين، كما يُكتب الرقم الدولي.
      child: Text(
        '${country.flag}  ${country.dialCode}',
        maxLines: 1,
        softWrap: false,
        textDirection: TextDirection.ltr,
        style: style,
      ),
    );
  }
}
