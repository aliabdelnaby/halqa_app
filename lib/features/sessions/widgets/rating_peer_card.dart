import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_avatar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_model.dart';
import 'rating_stars.dart';

/// بطاقة السؤال: صورة الزميل، و«كيف كانت جلستك مع...؟»، والمهارتان،
/// والنجوم ووصف اختيارها.
class RatingPeerCard extends StatelessWidget {
  const RatingPeerCard({
    super.key,
    required this.session,
    required this.gender,
    required this.stars,
    required this.onStars,
  });

  final SessionModel session;
  final StudentGender gender;
  final int stars;
  final ValueChanged<int> onStars;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final labels = [
      l10n.ratingStars1,
      l10n.ratingStars2,
      l10n.ratingStars3,
      l10n.ratingStars4,
      l10n.ratingStars5,
    ];
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        spacing: AppSpacing.md,
        children: [
          AppAvatar(
            name: session.peerName,
            size: AppSizes.avatarXl,
            branded: true,
          ),
          Text(
            l10n.ratingQuestion(gender.name, session.peerHandle),
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(color: colors.onSurface),
          ),
          // عزل الاتجاه حتى لا تختلط المهارة الإنجليزية بالعربية حول السهم.
          Text(
            '\u2068${session.firstSkill}\u2069 ↔ \u2068${session.secondSkill}\u2069',
            textAlign: TextAlign.center,
            style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          RatingStars(stars: stars, onChanged: onStars),
          if (stars > 0)
            Text(
              labels[stars - 1],
              style: text.titleMedium?.copyWith(color: colors.primary),
            ),
        ],
      ),
    );
  }
}
