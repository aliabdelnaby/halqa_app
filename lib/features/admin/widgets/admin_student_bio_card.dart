import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_danger_text_button.dart';

/// «النبذة» كما يراها الزملاء في الملف العام، و«مسح النبذة» لما لا يليق.
/// بلا نبذة سطر «لم يكتب نبذة» بلا زر.
class AdminStudentBioCard extends StatelessWidget {
  const AdminStudentBioCard({
    super.key,
    required this.bio,
    required this.onClear,
  });

  final String? bio;

  /// null أثناء إجراء آخر.
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final bio = this.bio;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.md,
        children: [
          Text(
            l10n.adminStudentBio,
            style: text.titleMedium?.copyWith(color: colors.onSurface),
          ),
          if (bio == null)
            Text(
              l10n.adminStudentNoBio,
              style: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            )
          else ...[
            Text(
              bio,
              style: text.bodyMedium?.copyWith(color: colors.onSurface),
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppDangerTextButton(
                label: l10n.adminBioClear,
                icon: Icons.delete_outline,
                onPressed: onClear,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
