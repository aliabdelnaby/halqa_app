import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../viewmodel/consents_cubit.dart';
import 'consent_tile.dart';

/// بطاقة الإقرارات: موافقة ولي الأمر وإقرار الطالب.
class ConsentsCard extends StatelessWidget {
  const ConsentsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final cubit = context.read<ConsentsCubit>();
    final state = context.watch<ConsentsCubit>().state;
    final enabled = !state.isSubmitting;
    return AppCard(
      elevated: true,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(
                Icons.fact_check,
                size: AppSizes.iconLg,
                color: colors.primary,
              ),
              Expanded(
                child: Text(
                  l10n.consentsSectionTitle,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          ConsentTile(
            badge: l10n.guardianConsentBadge,
            text: l10n.guardianConsentText,
            isChecked: state.guardianAccepted,
            onToggle: enabled ? cubit.guardianToggled : null,
          ),
          ConsentTile(
            badge: l10n.studentConsentBadge,
            text: l10n.studentConsentText,
            isChecked: state.studentAccepted,
            onToggle: enabled ? cubit.studentToggled : null,
            isTeal: true,
          ),
        ],
      ),
    );
  }
}
