import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../../auth/model/legal_document.dart';
import '../../auth/widgets/legal_document_text.dart';

/// يعرض الوثائق الأربع في لوحة سفلية، وكل وثيقة تفتح صفحة قراءتها.
Future<void> showLegalDocumentsSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      // فوق شريط التنقل السفلي، حتى لا يغطي آخر الوثائق.
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => const _LegalDocumentsSheet(),
    );

class _LegalDocumentsSheet extends StatelessWidget {
  const _LegalDocumentsSheet();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final margin = context.pageMargin;
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          margin,
          0,
          margin,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Text(
              l10n.settingsDocuments,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(color: colors.onSurface),
            ),
            for (final doc in LegalDocument.values)
              AppMenuTile(
                icon: doc.icon,
                title: doc.title(l10n),
                iconColor: doc.isTeal ? colors.secondary : colors.primary,
                soft: true,
                onTap: () {
                  // نغلق اللوحة ثم نفتح الوثيقة فوق الإعدادات.
                  final router = GoRouter.of(context);
                  Navigator.of(context).pop();
                  router.push(AppRoutes.legalDocument(doc));
                },
              ),
          ],
        ),
      ),
    );
  }
}
