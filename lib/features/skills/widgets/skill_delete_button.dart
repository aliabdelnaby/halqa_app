import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';

/// «حذف المهارة» نصي أحمر في آخر بطاقة التعديل، ومؤشر تحميل أثناء الحذف.
class SkillDeleteButton extends StatelessWidget {
  const SkillDeleteButton({
    super.key,
    required this.isDeleting,
    required this.onPressed,
  });

  final bool isDeleting;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Center(
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(foregroundColor: colors.error),
        child: isDeleting
            ? const SizedBox.square(
                dimension: AppSizes.iconMd,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(context.l10n.skillFormDelete, textAlign: TextAlign.center),
      ),
    );
  }
}
