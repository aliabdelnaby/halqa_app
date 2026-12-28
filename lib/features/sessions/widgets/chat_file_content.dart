import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/theme/app_spacing.dart';
import '../model/chat_message_model.dart';
import 'chat_text.dart';

/// ملف مرفق (PDF أو Office): أيقونة، والاسم والحجم، وزر التنزيل.
class ChatFileContent extends StatelessWidget {
  const ChatFileContent({
    super.key,
    required this.attachment,
    required this.mine,
    required this.onOpen,
  });

  final ChatAttachmentModel attachment;
  final bool mine;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final fg = mine ? colors.onPrimary : colors.onSurface;
    final pdf = attachment.name.toLowerCase().endsWith('.pdf');
    return InkWell(
      onTap: onOpen,
      borderRadius: AppRadius.buttonAll,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xs),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.md,
          children: [
            Container(
              width: AppSizes.featureIconBox,
              height: AppSizes.featureIconBox,
              decoration: BoxDecoration(
                color: fg.withValues(alpha: 0.15),
                borderRadius: AppRadius.buttonAll,
              ),
              child: Icon(
                pdf
                    ? Icons.picture_as_pdf_outlined
                    : Icons.description_outlined,
                color: fg,
              ),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attachment.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge?.copyWith(color: fg),
                  ),
                  Text(
                    context.fileSize(attachment.sizeBytes),
                    style: text.bodySmall?.copyWith(
                      color: fg.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.download, size: AppSizes.iconMd, color: fg),
          ],
        ),
      ),
    );
  }
}
