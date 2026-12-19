import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_spacing.dart';
import '../model/onboarding_page_model.dart';
import 'onboarding_feature_chip.dart';
import 'onboarding_image_card.dart';
import 'onboarding_text_card.dart';

/// محتوى صفحة ترحيب واحدة، في منتصف المساحة بين الرأس والأزرار.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.page,
    required this.pageIndex,
    required this.pageCount,
  });

  final OnboardingPageModel page;
  final int pageIndex;
  final int pageCount;

  @override
  Widget build(BuildContext context) {
    // التمرير للشاشات القصيرة فقط، وفي الطبيعية يبقى المحتوى في المنتصف.
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: context.pageMargin),
        child: Column(
          spacing: AppSpacing.lg,
          children: [
            OnboardingImageCard(
              image: page.image,
              bannerIcon: page.bannerIcon,
              banner: page.banner,
            ),
            // IntrinsicHeight يجعل البطاقات الثلاث بارتفاع واحد
            // حتى لو التفّ نص إحداها لسطرين.
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: AppSpacing.sm,
                children: [
                  for (final feature in page.features)
                    Expanded(child: OnboardingFeatureChip(feature: feature)),
                ],
              ),
            ),
            OnboardingTextCard(
              eyebrow: page.eyebrow,
              title: page.title,
              body: page.body,
              pageIndex: pageIndex,
              pageCount: pageCount,
            ),
          ],
        ),
      ),
    );
  }
}
