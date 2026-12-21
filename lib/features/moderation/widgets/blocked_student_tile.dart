import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/blocked_student_model.dart';

/// طالب محظور: صورته واسم المستخدم والاسم، وزر «إلغاء الحظر».
class BlockedStudentTile extends StatelessWidget {
  const BlockedStudentTile({
    super.key,
    required this.student,
    required this.isBusy,
    required this.onUnblock,
  });

  final BlockedStudentModel student;
  final bool isBusy;

  /// null يعطّل الزر أثناء إلغاء حظر طالب آخر.
  final VoidCallback? onUnblock;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              AppAvatar(name: student.displayName, size: AppSizes.avatarMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      student.username,
                      textDirection: TextDirection.ltr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      student.displayName,
                      style: text.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          OutlinedButton(
            onPressed: isBusy ? null : onUnblock,
            child: isBusy
                ? const SizedBox.square(
                    dimension: AppSizes.iconSm,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(context.l10n.unblockAction),
          ),
        ],
      ),
    );
  }
}
