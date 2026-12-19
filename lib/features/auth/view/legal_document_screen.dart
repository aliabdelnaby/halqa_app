import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_constrained_content.dart';
import '../../../shared/widgets/app_top_bar.dart';
import '../model/legal_document.dart';
import '../widgets/legal_document_text.dart';
import '../widgets/legal_hero_card.dart';
import '../widgets/legal_section_card.dart';

/// صفحة قراءة وثيقة قانونية: رأس ملون ثم أقسامها في بطاقات.
class LegalDocumentScreen extends StatelessWidget {
  const LegalDocumentScreen({super.key, required this.document});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final accent = document.isTeal ? colors.secondary : colors.primary;
    final sections = document.sections(l10n);
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(
            title: document.title(l10n),
            showBrandMark: true,
            onBack: () => context.canPop()
                ? context.pop()
                : context.go(AppRoutes.authGateway),
          ),
          Expanded(
            child: AppConstrainedContent(
              // قائمة كسولة لأن الوثيقة طويلة.
              child: ListView.separated(
                padding:
                    EdgeInsets.symmetric(
                      horizontal: context.pageMargin,
                      vertical: AppSpacing.xl,
                    ).copyWith(
                      bottom:
                          AppSpacing.xl + MediaQuery.paddingOf(context).bottom,
                    ),
                itemCount: sections.length + 1,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: AppSpacing.lg),
                itemBuilder: (context, i) {
                  if (i == 0) return LegalHeroCard(document: document);
                  final (title, body) = sections[i - 1];
                  return LegalSectionCard(
                    title: title,
                    body: body,
                    accent: accent,
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
