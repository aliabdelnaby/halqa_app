import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/legal_document.dart';

/// قسم واحد من الوثيقة في بطاقة: العنوان الملون، ثم الفقرات والبنود.
class LegalSectionCard extends StatelessWidget {
  const LegalSectionCard({
    super.key,
    required this.title,
    required this.body,
    required this.accent,
  });

  final String title;

  /// النص بصيغة LegalBlock.parse.
  final String body;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final paragraph = text.bodyLarge?.copyWith(color: colors.onSurface);
    final muted = text.bodyMedium?.copyWith(color: colors.onSurfaceVariant);
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(title, style: text.headlineSmall?.copyWith(color: accent)),
          for (final block in LegalBlock.parse(body))
            switch (block) {
              LegalHeading(:final text) => Padding(
                padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
                child: Text(
                  text,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: colors.onSurface),
                ),
              ),
              LegalNote(:final text) => Text(text, style: muted),
              LegalParagraph(:final text) => Text(text, style: paragraph),
              // البنود بإزاحة من البداية كما في التصميم.
              LegalItem(:final text, :final term) => Padding(
                padding: const EdgeInsetsDirectional.only(start: AppSpacing.xl),
                child: Text.rich(
                  TextSpan(
                    children: [
                      if (term != null)
                        TextSpan(
                          text: '$term ',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      TextSpan(text: text),
                    ],
                  ),
                  style: paragraph,
                ),
              ),
            },
        ],
      ),
    );
  }
}
