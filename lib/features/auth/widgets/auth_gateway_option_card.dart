import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// بطاقة خيار في بوابة الدخول: أيقونة في دائرة ملوّنة بجانب عنوان ووصف،
/// وتحتها زر الخيار. تُستخدم لتسجيل الدخول ولإنشاء الحساب.
class AuthGatewayOptionCard extends StatelessWidget {
  const AuthGatewayOptionCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.title,
    required this.subtitle,
    required this.button,
    this.borderColor,
  });

  // دائرة الأيقونة في Figma (خاصة بهذه البطاقة).
  static const double _iconCircle = 48;

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final String title;
  final String subtitle;
  final Widget button;

  /// بطاقة إنشاء الحساب مميزة بحدود تركوازية.
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.lg),
      borderColor: borderColor,
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          Row(
            spacing: AppSpacing.md,
            children: [
              Container(
                width: _iconCircle,
                height: _iconCircle,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: AppSizes.iconLg, color: iconColor),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: text.titleLarge?.copyWith(color: colors.onSurface),
                    ),
                    Text(
                      subtitle,
                      style: text.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          button,
        ],
      ),
    );
  }
}
