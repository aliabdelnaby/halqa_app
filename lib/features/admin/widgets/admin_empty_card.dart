import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// بطاقة حالة فارغة في واجهة المدير: أيقونة في دائرة، وعنوان، وسطر اختياري.
/// [teal] للحالة المطمئنة (لا بلاغات مفتوحة).
class AdminEmptyCard extends StatelessWidget {
  const AdminEmptyCard({
    super.key,
    required this.icon,
    required this.title,
    this.body,
    this.teal = false,
  });

  final IconData icon;
  final String title;
  final String? body;
  final bool teal;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final extra = context.extraColors;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        spacing: AppSpacing.md,
        children: [
          Container(
            width: AppSizes.successCircle,
            height: AppSizes.successCircle,
            decoration: BoxDecoration(
              color: teal ? extra.turquoiseSoft : extra.purpleSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: AppSizes.emptyStateIcon,
              color: teal ? colors.secondary : colors.primary,
            ),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          if (body case final b?)
            Text(
              b,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
        ],
      ),
    );
  }
}
