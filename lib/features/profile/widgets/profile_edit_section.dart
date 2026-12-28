import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// بطاقة قسم في تعديل الملف: عنوان (وبعده قفل للبيانات الخاصة) وشرح اختياري.
class ProfileEditSection extends StatelessWidget {
  const ProfileEditSection({
    super.key,
    required this.title,
    required this.children,
    this.subtitle,
    this.locked = false,
  });

  final String title;
  final String? subtitle;

  /// قفل بجانب العنوان: البيانات لا تظهر للآخرين ولا تُعدَّل من هنا.
  final bool locked;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.lg,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.xs,
            children: [
              Row(
                spacing: AppSpacing.sm,
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: text.titleLarge?.copyWith(color: colors.onSurface),
                    ),
                  ),
                  if (locked)
                    Icon(
                      Icons.lock_outline,
                      size: AppSizes.iconMd,
                      color: colors.onSurface,
                    ),
                ],
              ),
              if (subtitle case final line?)
                Text(
                  line,
                  style: text.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
            ],
          ),
          ...children,
        ],
      ),
    );
  }
}
