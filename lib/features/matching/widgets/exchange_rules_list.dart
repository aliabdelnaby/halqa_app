import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../auth/model/registration_model.dart';

/// قواعد التبادل الثابتة بعلامات صح، ومعها اختيارياً قاعدة «المرسل يعلّم أولاً».
class ExchangeRulesList extends StatelessWidget {
  const ExchangeRulesList({
    super.key,
    required this.gender,
    this.showSenderFirst = false,
  });

  /// جنس الطالب الحالي لصياغة «بين طالبين» أو «بين طالبتين».
  final StudentGender gender;
  final bool showSenderFirst;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final rules = [
      l10n.exchangeRuleFree,
      l10n.exchangeRuleOnline,
      l10n.exchangeRuleDuration,
      l10n.exchangeRulePair(gender.name),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.md,
      children: [
        for (final rule in rules)
          _RuleRow(
            icon: Icons.check_circle_outline,
            color: colors.secondary,
            text: rule,
          ),
        if (showSenderFirst)
          _RuleRow(
            icon: Icons.swap_horiz,
            color: colors.primary,
            text: l10n.exchangeRuleSenderFirst(gender.name),
          ),
      ],
    );
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppSpacing.sm,
      children: [
        Icon(icon, size: AppSizes.iconMd, color: color),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: Theme.of(context).colorScheme.onSurface),
          ),
        ),
      ],
    );
  }
}
