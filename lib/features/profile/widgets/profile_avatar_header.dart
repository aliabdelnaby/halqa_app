import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';

/// الصورة الشخصية بحروف الاسم (تتغير مع كتابة الاسم) وشرح الخصوصية تحتها.
class ProfileAvatarHeader extends StatelessWidget {
  const ProfileAvatarHeader({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Column(
      spacing: AppSpacing.md,
      children: [
        AppAvatar(name: name, size: AppSizes.avatarXl, branded: true),
        Text(
          context.l10n.profileEditAvatarNote,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: colors.onSurfaceVariant),
        ),
      ],
    );
  }
}
