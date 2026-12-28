import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';

/// يعرض رسالة قصيرة أسفل الشاشة، ويخفي السابقة حتى لا تتراكم.
/// مع [success] تظهر بلون النجاح وعلامة صح (مثل «تم حفظ التغييرات»).
void showAppSnackBar(
  BuildContext context,
  String message, {
  bool success = false,
}) {
  final extra = context.extraColors;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: success ? extra.success : null,
        content: success
            ? Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(
                    Icons.check_circle,
                    size: AppSizes.iconMd,
                    color: extra.onSuccess,
                  ),
                  Expanded(
                    child: Text(
                      message,
                      style: TextStyle(color: extra.onSuccess),
                    ),
                  ),
                ],
              )
            : Text(message),
      ),
    );
}
