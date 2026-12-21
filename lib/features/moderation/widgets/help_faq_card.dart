import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_no_results.dart';
import '../../auth/model/registration_model.dart';
import '../model/help_faq.dart';
import 'help_faq_text.dart';
import 'help_faq_tile.dart';

/// بطاقة «الأسئلة الشائعة في حلقة» بالأسئلة المطابقة للبحث، والأول مفتوح
/// ما لم يكن هناك بحث.
class HelpFaqCard extends StatelessWidget {
  const HelpFaqCard({
    super.key,
    required this.faqs,
    required this.query,
    required this.gender,
  });

  final List<HelpFaq> faqs;
  final String query;
  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final shown = [
      for (final f in faqs)
        if (f.matches(l10n, gender, query)) f,
    ];
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.sm,
            children: [
              Icon(
                Icons.help_center_outlined,
                size: AppSizes.iconMd,
                color: colors.secondary,
              ),
              Expanded(
                child: Text(
                  l10n.helpFaqTitle,
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
            ],
          ),
          if (shown.isEmpty)
            AppNoResults(message: l10n.helpFaqNoResults)
          else
            for (final (i, faq) in shown.indexed)
              HelpFaqTile(
                // المفتاح يحفظ حالة الفتح عند تغيّر نتائج البحث.
                key: ValueKey(faq),
                question: faq.question(l10n, gender),
                answer: faq.answer(l10n, gender),
                initiallyExpanded: i == 0 && query.trim().isEmpty,
              ),
        ],
      ),
    );
  }
}
