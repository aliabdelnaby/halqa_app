import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_sizes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../model/chat_message_model.dart';

/// صورة مرفقة بنسبة 4:3 تُفتح على الشاشة كاملة بالضغط. صور البيانات
/// الوهمية بلا ملف تظهر مربعاً بأيقونة.
class ChatImageContent extends StatelessWidget {
  const ChatImageContent({super.key, required this.attachment});

  final ChatAttachmentModel attachment;

  /// الملف المختار على الجهاز، أو رابط المتصفح على الويب.
  static Widget image(String path, {BoxFit fit = BoxFit.cover}) =>
      kIsWeb ? Image.network(path, fit: fit) : Image.file(File(path), fit: fit);

  void _open(BuildContext context) => showDialog<void>(
    context: context,
    builder: (context) => Dialog.fullscreen(
      backgroundColor: Theme.of(context).colorScheme.scrim,
      child: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(
              child: image(attachment.path, fit: BoxFit.contain),
            ),
          ),
          SafeArea(
            child: IconButton(
              onPressed: () => Navigator.pop(context),
              tooltip: context.l10n.sessionChatClose,
              color: Theme.of(context).colorScheme.onPrimary,
              icon: const Icon(Icons.close),
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final hasFile = attachment.path.isNotEmpty;
    return Semantics(
      label: context.l10n.sessionChatImage,
      image: true,
      child: GestureDetector(
        onTap: hasFile ? () => _open(context) : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.chatImageWidth),
          child: AspectRatio(
            aspectRatio: 4 / 3,
            child: ClipRRect(
              borderRadius: AppRadius.buttonAll,
              child: hasFile
                  ? image(attachment.path)
                  : ColoredBox(
                      color: context.extraColors.purpleSoft,
                      child: Icon(
                        Icons.image_outlined,
                        size: AppSizes.emptyStateIcon,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
