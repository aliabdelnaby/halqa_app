import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_avatar.dart';

/// طرف في بطاقة تفاصيل التطابق: الصورة بحلقة تركوازية، والاسم، وأسطر تحته.
class MatchPartyColumn extends StatelessWidget {
  const MatchPartyColumn({
    super.key,
    required this.avatarName,
    required this.title,
    required this.lines,
    this.ltrTitle = false,
  });

  final String avatarName;
  final String title;

  /// اسم المستخدم لاتيني فيُعرض باتجاهه.
  final bool ltrTitle;
  final List<Widget> lines;

  @override
  Widget build(BuildContext context) {
    final onCard = Theme.of(context).colorScheme.onPrimary;
    return Column(
      spacing: AppSpacing.xs,
      children: [
        Container(
          padding: const EdgeInsets.all(AppSizes.avatarRing),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: context.extraColors.turquoiseBright,
              width: AppSizes.avatarRing,
            ),
          ),
          child: AppAvatar(name: avatarName, size: AppSizes.avatarLg),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          title,
          textAlign: TextAlign.center,
          textDirection: ltrTitle ? TextDirection.ltr : null,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(color: onCard),
        ),
        ...lines,
      ],
    );
  }
}
