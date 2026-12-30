import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_card.dart';
import '../model/admin_subject_model.dart';
import 'admin_stat_icon.dart';

/// «المواد الدراسية» في الإعدادات: ملخص بعدد المفعّلة والموقوفة، والضغط
/// يفتح صفحة المواد حيث الإضافة والتعديل والإيقاف.
class AdminSubjectsCard extends StatelessWidget {
  const AdminSubjectsCard({
    super.key,
    required this.subjects,
    required this.onOpen,
  });

  final List<AdminSubjectModel> subjects;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final active = subjects.where((s) => s.isActive).length;
    return AppCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              const AdminStatIcon(
                icon: Icons.menu_book_outlined,
                tone: AdminStatTone.purple,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.adminSubjectsTitle,
                      style: text.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    Text(
                      l10n.adminSubjectsSummary(
                        active,
                        subjects.length - active,
                      ),
                      style: text.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: AppSizes.iconMd,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
