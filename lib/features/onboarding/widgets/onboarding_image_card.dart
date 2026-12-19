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

  // مقاسات خاصة بهذه البطاقة في Figma.
  static const double _imageHeight = 192;
  static const double _bannerHeight = 32;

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
          // الصورة أطول من مكانها، فنقصّها cover كما في التصميم.
          Image.asset(
            image,
            height: _imageHeight,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Container(
            height: _bannerHeight,
            color: colors.primary,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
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
