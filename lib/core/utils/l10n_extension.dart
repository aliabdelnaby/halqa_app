import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

/// اختصار للوصول إلى النصوص المترجمة: context.l10n.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}
