import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../model/skill_category_model.dart';
import 'skill_category_card.dart';

/// شبكة المجالات بعمودين، وبطاقتا كل صف بارتفاع واحد.
class SkillCategoriesGrid extends StatelessWidget {
  const SkillCategoriesGrid({
    super.key,
    required this.categories,
    required this.onExplore,
  });

  static const int _columns = 2;

  final List<SkillCategoryModel> categories;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: AppSpacing.md,
      children: [
        for (var row = 0; row < categories.length; row += _columns)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.md,
              children: [
                for (var i = row; i < row + _columns; i++)
                  Expanded(
                    child: i < categories.length
                        ? SkillCategoryCard(
                            category: categories[i],
                            // ألوان المربعات متبادلة كرقعة الشطرنج كما في التصميم.
                            tealIcon: (i ~/ _columns + i % _columns).isOdd,
                            onExplore: onExplore,
                          )
                        : const SizedBox.shrink(),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
