import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/contact_target_model.dart';

/// «الحساب»: اسم المدير وبريده مخفياً جزئياً، ثم «تسجيل الخروج» بالأحمر.
class AdminAccountCard extends StatelessWidget {
  const AdminAccountCard({
    super.key,
    required this.name,
    required this.email,
    required this.onSignOut,
  });

  final String name;
  final String? email;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final mail = email;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminAccountTitle,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          Row(
            spacing: AppSpacing.md,
            children: [
              AppAvatar(name: name, size: AppSizes.avatarLg, branded: true),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: text.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    if (mail != null)
                      Text(
                        ContactTargetModel(
                          channel: ContactChannel.email,
                          destination: mail,
                        ).masked,
                        textDirection: TextDirection.ltr,
                        style: text.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          Divider(height: 1, color: colors.surfaceContainerHigh),
          InkWell(
            onTap: onSignOut,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  Icon(
                    Icons.logout,
                    size: AppSizes.iconMd,
                    color: colors.error,
                  ),
                  Expanded(
                    child: Text(
                      l10n.signOut,
                      style: text.titleSmall?.copyWith(color: colors.error),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
