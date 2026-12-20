import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';
import 'exchange_rules_list.dart';

/// بطاقة «كيف يتم التبادل؟» بحدود تركوازية وقواعد التبادل.
class ExchangeHowCard extends StatelessWidget {
  const ExchangeHowCard({super.key, required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: AppRadius.cardAll,
        border: Border.all(color: colors.secondary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.xl,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Container(
                width: AppSizes.featureIconBox,
                height: AppSizes.featureIconBox,
                decoration: BoxDecoration(
                  color: context.extraColors.turquoiseSoft,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.info_outline,
                  size: AppSizes.iconMd,
                  color: colors.secondary,
                ),
              ),
              Expanded(
                child: Text(
                  context.l10n.exchangeHowTitle,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          ExchangeRulesList(gender: gender, showSenderFirst: true),
        ],
      ),
    );
  }
}
