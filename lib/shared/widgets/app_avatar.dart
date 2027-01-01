import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_extra_colors.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_text_styles.dart';

/// الصورة الشخصية الدائرية بحلقة. لا صور حقيقية: يظهر للجميع أول حرف من
/// الاسم الأول وأول حرف من الاسم الثاني، فيبقى الشكل موحداً.
class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    required this.name,
    this.size = AppSizes.avatarMd,
    this.branded = false,
  });

  /// بتدرّج الهوية وحروف بيضاء وحلقة بيضاء بظل (رأس تعديل الملف).
  final bool branded;

  // نسبة الحروف إلى قطر الدائرة.
  static const double _lettersRatio = 0.36;

  // فاصل غير مرئي يمنع اتصال الحرفين العربيين فيظهران كحرفين مستقلين.
  static const String _nonJoiner = '\u200C';

  static const String _article = 'ال';

  final String name;
  final double size;

  /// أول حرف من أول كلمتين في الاسم (أو حرف واحد لاسم من كلمة واحدة).
  static String initialsOf(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    return words
        .take(2)
        .map((w) => _firstLetter(w).toUpperCase())
        .join(_nonJoiner);
  }

  // «ال» التعريف لا تُحسب: حرف «العتيبي» هو «ع» لا «ا».
  static String _firstLetter(String word) {
    final letters = word.characters;
    final skipArticle = word.startsWith(_article) && letters.length > 2;
    return letters.elementAt(skipArticle ? _article.length : 0);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(
        branded ? AppSizes.avatarRingWide : AppSizes.avatarRing,
      ),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: branded ? colors.surfaceContainerLowest : colors.secondary,
        boxShadow: branded ? AppShadows.md(colors.shadow) : null,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: branded ? null : context.extraColors.purpleSoft,
          gradient: branded ? context.extraColors.brandGradient : null,
        ),
        child: Center(
          // FittedBox حتى لا تخرج الحروف من الدائرة مع تكبير الخط.
          child: FittedBox(
            child: Text(
              initialsOf(name),
              textAlign: TextAlign.center,
              style: AppTextStyles.labelCairo.copyWith(
                fontSize: size * _lettersRatio,
                fontWeight: FontWeight.w700,
                color: branded ? context.extraColors.onBrandGradient : colors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
