import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_primary_button.dart';

/// لون رسالة الحالة: بنفسجي للفراغ، وتركوازي للدعوة، وأحمر للخطأ.
enum MatchesMessageTone { purple, teal, error }

/// بطاقة رسالة في وسط التطابقات: أيقونة في مربع، وعنوان، ووصف أو زر.
class MatchesMessageCard extends StatelessWidget {
  const MatchesMessageCard({
    super.key,
    required this.icon,
    required this.title,
    this.tone = MatchesMessageTone.purple,
    this.body,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final MatchesMessageTone tone;
  final String? body;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final text = Theme.of(context).textTheme;
    final isError = tone == MatchesMessageTone.error;
    final (background, foreground) = switch (tone) {
      MatchesMessageTone.purple => (extra.purpleSoft, colors.primary),
      MatchesMessageTone.teal => (extra.turquoiseSoft, colors.secondary),
      MatchesMessageTone.error => (colors.errorContainer, colors.error),
    };
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      borderColor: isError ? colors.errorContainer : null,
      child: Column(
        spacing: AppSpacing.lg,
        children: [
          // الخطأ في دائرة، والباقي في مربع بزوايا كما في التصميم.
          Container(
            width: AppSizes.messageIconBox,
            height: AppSizes.messageIconBox,
            decoration: BoxDecoration(
              color: background,
              shape: isError ? BoxShape.circle : BoxShape.rectangle,
              borderRadius: isError ? null : AppRadius.cardAll,
              border: isError
                  ? null
                  : Border.all(color: colors.surfaceContainerHighest),
            ),
            child: Icon(icon, size: AppSizes.iconLg, color: foreground),
          ),
          Text(
            title,
            textAlign: TextAlign.center,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          if (body case final body?)
            Text(
              body,
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
          if (actionLabel case final label?)
            AppPrimaryButton(
              label: label,
              leadingIcon: actionIcon,
              expanded: false,
              onPressed: onAction,
            ),
        ],
      ),
    );
  }
}
