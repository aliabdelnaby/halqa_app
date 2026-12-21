import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/legal_document.dart';
import '../../auth/widgets/legal_document_text.dart';

/// تبويب «الميثاق والسياسة»: الوثائق الأربع في بطاقة بفواصل، وكل وثيقة
/// تفتح صفحة قراءتها، وتحتها تاريخ آخر تحديث.
class CharterSection extends StatelessWidget {
  const CharterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.lg,
      children: [
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, doc) in LegalDocument.values.indexed) ...[
                if (i > 0)
                  Divider(height: 1, color: colors.surfaceContainerHigh),
                InkWell(
                  onTap: () => context.push(AppRoutes.legalDocument(doc)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xxl,
                      vertical: AppSpacing.xl,
                    ),
                    child: Row(
                      spacing: AppSpacing.md,
                      children: [
                        Expanded(
                          child: Text(
                            doc.title(l10n),
                            style: text.titleSmall
                                ?.copyWith(color: colors.onSurface),
                          ),
                        ),
                        // تنعكس تلقائياً فتشير للأمام في اللغتين.
                        Icon(
                          Icons.chevron_right,
                          size: AppSizes.iconMd,
                          color: colors.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        Text(
          l10n.legalLastUpdated,
          textAlign: TextAlign.center,
          style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
