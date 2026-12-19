import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/legal_document.dart';
import 'legal_document_text.dart';

/// بطاقة وثيقة في قائمة الموافقات: أيقونة، واسم ووصف، ورابط القراءة.
class LegalDocumentCard extends StatelessWidget {
  const LegalDocumentCard({
    super.key,
    required this.document,
    required this.onRead,
  });

  // مربع الأيقونة في التصميم.
  static const double _iconBox = 48;

  final LegalDocument document;
  final VoidCallback onRead;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final accent = document.isTeal ? colors.secondary : colors.primary;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.lg,
        children: [
          Container(
            width: _iconBox,
            height: _iconBox,
            decoration: BoxDecoration(
              color: document.isTeal ? extra.turquoiseSoft : extra.purpleSoft,
              borderRadius: AppRadius.buttonAll,
            ),
            child: Icon(document.icon, size: AppSizes.iconLg, color: accent),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  document.title(l10n),
                  style: text.titleLarge?.copyWith(color: colors.onSurface),
                ),
                Text(
                  document.description(l10n),
                  style: text.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                TextButton.icon(
                  onPressed: onRead,
                  icon: const Icon(Icons.arrow_forward, size: AppSizes.iconMd),
                  iconAlignment: IconAlignment.end,
                  label: Text(document.readLabel(l10n)),
                  style: TextButton.styleFrom(
                    foregroundColor: accent,
                    padding: EdgeInsets.zero,
                    visualDensity: VisualDensity.compact,
                    textStyle: text.labelLarge,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
