import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_breakpoints.dart';
import '../../../core/theme/app_extra_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_icon_circle_button.dart';
import '../../../shared/widgets/app_menu_tile.dart';
import '../../../shared/widgets/app_note_card.dart';
import '../../auth/model/registration_model.dart';
import '../data/chat_media.dart';

/// لوحة «إرسال مرفق»: صورة من المعرض، أو التقاط صورة، أو ملف، مع تنبيه
/// الحجم والخصوصية. ترجع المصدر المختار، أو null إن أُغلقت.
Future<AttachmentSource?> showChatAttachmentSheet(
  BuildContext context, {
  required StudentGender gender,
}) => showModalBottomSheet<AttachmentSource>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => _ChatAttachmentSheet(gender: gender),
);

class _ChatAttachmentSheet extends StatelessWidget {
  const _ChatAttachmentSheet({required this.gender});

  final StudentGender gender;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final extra = context.extraColors;
    final margin = context.pageMargin;
    Widget option(AttachmentSource source, IconData icon, String title) =>
        AppMenuTile(
          icon: icon,
          title: title,
          iconColor: source == AttachmentSource.camera
              ? colors.secondary
              : colors.primary,
          iconBoxColor: source == AttachmentSource.camera
              ? extra.turquoiseSoft
              : extra.purpleSoft,
          onTap: () => Navigator.pop(context, source),
        );
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(
          margin,
          0,
          margin,
          AppSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.md,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.sessionChatAttach,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: colors.onSurface),
                  ),
                ),
                AppIconCircleButton(
                  icon: Icons.close,
                  tooltip: l10n.sessionChatClose,
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            option(
              AttachmentSource.gallery,
              Icons.photo_library_outlined,
              l10n.sessionChatAttachGallery,
            ),
            option(
              AttachmentSource.camera,
              Icons.photo_camera_outlined,
              l10n.sessionChatAttachCamera,
            ),
            option(
              AttachmentSource.document,
              Icons.description_outlined,
              l10n.sessionChatAttachDocument,
            ),
            AppNoteCard(
              icon: Icons.shield,
              text: l10n.sessionChatAttachNote(gender.name),
              tone: AppNoteTone.teal,
            ),
          ],
        ),
      ),
    );
  }
}
