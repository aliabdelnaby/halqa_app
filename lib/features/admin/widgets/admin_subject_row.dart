import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../model/admin_subject_model.dart';

/// مادة في الإعدادات: الاسم بالعربي والإنجليزي، ومفتاح التفعيل. الموقوفة
/// بخلفية فاتحة ونص باهت. الضغط على الصف يفتح التعديل.
class AdminSubjectRow extends StatelessWidget {
  const AdminSubjectRow({
    super.key,
    required this.subject,
    required this.onTap,
    required this.onActiveChanged,
  });

  final AdminSubjectModel subject;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onActiveChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final active = subject.isActive;
    return Material(
      color: active
          ? colors.surfaceContainerLowest
          : colors.surfaceContainerLow,
      borderRadius: AppRadius.inputAll,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.inputAll,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subject.title,
                      style: text.titleMedium?.copyWith(
                        color: active
                            ? colors.onSurface
                            : colors.onSurfaceVariant,
                      ),
                    ),
                    if (subject.titleEn case final en?)
                      Text(
                        en,
                        textDirection: TextDirection.ltr,
                        style: text.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              Switch(value: active, onChanged: onActiveChanged),
            ],
          ),
        ),
      ),
    );
  }
}
