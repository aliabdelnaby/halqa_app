import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_sizes.dart';

/// زر نصي بلون الخطأ لإجراء لا رجوع فيه (حذف الحساب، إلغاء طلب أو جلسة)،
/// أخف من الأزرار الممتلئة حتى لا يُضغط بالخطأ، مع مؤشر أثناء التنفيذ.
class AppDangerTextButton extends StatelessWidget {
  const AppDangerTextButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return TextButton.icon(
      onPressed: isLoading ? null : onPressed,
      style: TextButton.styleFrom(foregroundColor: colors.error),
      icon: isLoading
          ? SizedBox.square(
              dimension: AppSizes.iconSm,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colors.error,
              ),
            )
          : Icon(icon),
      label: Text(label, textAlign: TextAlign.center),
    );
  }
}
