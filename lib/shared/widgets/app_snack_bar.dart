import 'package:material_ui/material_ui.dart';

/// يعرض رسالة قصيرة أسفل الشاشة، ويخفي السابقة حتى لا تتراكم.
void showAppSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
}
