import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';

/// طالب في بطاقات المدير: حروف اسمه على تدرّج الهوية، وسطر علوي (التسمية أو
/// الاسم) واسم المستخدم تحته، ووسوم اختيارية. الحساب المحذوف بلا اسم.
/// [onTap] يفتح بيانات الطالب.
class AdminPersonCell extends StatelessWidget {
  const AdminPersonCell({
    super.key,
    required this.title,
    required this.username,
    this.avatarName,
    this.chips = const [],
    this.onTap,
  });

  final String title;
  final String? username;

  /// الاسم الذي تؤخذ منه الحروف، واسم المستخدم إن لم يوجد.
  final String? avatarName;
  final List<Widget> chips;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final user = username;
    final cell = Row(
      spacing: AppSpacing.sm,
      children: [
        AppAvatar(
          name: avatarName ?? user ?? '?',
          size: AppSizes.avatarMd,
          branded: true,
        ),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.xs,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: text.titleSmall?.copyWith(color: colors.onSurface),
              ),
              ...chips,
              Text(
                // اسم المستخدم لاتيني فيُعرض من اليسار حتى في العربية.
                user == null
                    ? context.l10n.adminReportDeletedAccount
                    : '\u2066@$user\u2069',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
    if (onTap == null) return cell;
    return InkWell(onTap: onTap, child: cell);
  }
}
