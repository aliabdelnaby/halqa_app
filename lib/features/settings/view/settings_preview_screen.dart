import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';

import '../../../core/utils/l10n_extension.dart';
import '../widgets/language_toggle_button.dart';
import '../widgets/theme_toggle_button.dart';

/// صفحة مؤقتة لتجربة الأساس (الثيم والترجمة) قبل وصول الشاشات الحقيقية.
class SettingsPreviewScreen extends StatelessWidget {
  const SettingsPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16,
          children: [
            Text(
              l10n.previewMessage,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const ThemeToggleButton(),
            const LanguageToggleButton(),
            // مؤقت: يفتح صفحة فحص التصميم.
            TextButton(
              onPressed: () => context.push(AppRoutes.designCheck),
              child: Text(l10n.designCheckButton),
            ),
          ],
        ),
      ),
    );
  }
}
