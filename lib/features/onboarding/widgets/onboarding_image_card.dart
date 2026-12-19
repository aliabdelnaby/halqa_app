import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';

/// بطاقة صورة الترحيب، وتحتها شريط بنفسجي فيه أيقونة وجملة قصيرة.
class OnboardingImageCard extends StatelessWidget {
  const OnboardingImageCard({
    super.key,
    required this.image,
    required this.bannerIcon,
    required this.banner,
  });

  // مقاسات خاصة بهذه البطاقة في Figma: الصورة 348×192 والشريط 32.
  static const double _imageAspectRatio = 348 / 192;
  static const double _bannerMinHeight = 32;

  final String image;
  final IconData bannerIcon;
  final String banner;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AppCard(
      elevated: true,
      child: Column(
        children: [
          // نسبة ثابتة لا ارتفاع ثابت: الصورة تكبر مع عرض البطاقة على التابلت.
          AspectRatio(
            aspectRatio: _imageAspectRatio,
            child: Image.asset(image, fit: BoxFit.cover),
          ),
          Container(
            constraints: const BoxConstraints(minHeight: _bannerMinHeight),
            color: colors.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: AppSpacing.xs,
              children: [
                Icon(
                  bannerIcon,
                  size: AppSizes.iconSm,
                  color: context.extraColors.turquoiseBright,
                ),
                Flexible(
                  child: Text(
                    banner,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium
                        ?.copyWith(color: colors.onPrimary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
