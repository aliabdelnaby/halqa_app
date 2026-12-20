import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_assets.dart';

import '../../core/theme/app_breakpoints.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import 'app_back_button.dart';
import 'app_constrained_content.dart';

/// الشريط العلوي الأبيض: عنوان في المنتصف، وزر رجوع اختياري في البداية.
/// مع [showBrandMark] يصبح العنوان في البداية وقبله رمز الشعار (صفحات الوثائق).
/// ومع [centerTitle] = false يبقى العنوان في البداية بجانب زر الرجوع.
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.showBrandMark = false,
    this.centerTitle = true,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final bool showBrandMark;
  final bool centerTitle;

  /// سطر شرح صغير تحت العنوان (مثل صفحة إرسال الطلب).
  final String? subtitle;

  /// زر في نهاية الشريط (مثل المساعدة). بلا قيمة تبقى مساحة فارغة مقابلة.
  final Widget? trailing;

  /// بلا زر رجوع إن كان null (مثل صفحة النجاح).
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    // مساحة مقابلة لزر الرجوع حتى يبقى العنوان في المنتصف تماماً.
    const side = SizedBox(width: AppSizes.backButton);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: colors.surfaceContainerHigh)),
      ),
      child: SafeArea(
        bottom: false,
        child: AppConstrainedContent(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSizes.appBarHeight),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.pageMargin,
                vertical: AppSpacing.sm,
              ),
              child: Row(
                spacing: AppSpacing.sm,
                children: [
                  if (onBack != null)
                    AppBackButton(onPressed: onBack!, tinted: true)
                  else
                    side,
                  if (showBrandMark)
                    // الرمز أبيض في الملف، فنلوّنه بالثانوي فوق الشريط الأبيض.
                    SvgPicture.asset(
                      AppAssets.logoMark,
                      width: AppSizes.backButton,
                      height: AppSizes.backButton,
                      colorFilter: ColorFilter.mode(
                        colors.secondary,
                        BlendMode.srcIn,
                      ),
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: showBrandMark || !centerTitle
                          ? CrossAxisAlignment.start
                          : CrossAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          textAlign: showBrandMark || !centerTitle
                              ? TextAlign.start
                              : TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.appBarTitle.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        if (subtitle case final line?)
                          Text(
                            line,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: colors.onSurfaceVariant),
                          ),
                      ],
                    ),
                  ),
                  if (trailing case final action?)
                    action
                  else if (!showBrandMark)
                    side,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
