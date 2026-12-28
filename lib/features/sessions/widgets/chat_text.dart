import 'package:material_ui/material_ui.dart';

import '../../../core/utils/l10n_extension.dart';

/// تنسيقات الشات: المدة «0:42»، وحجم الملف «1.2 ميجابايت».
extension ChatTextX on BuildContext {
  String clock(Duration d) {
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '${d.inMinutes}:$seconds';
  }

  String fileSize(int bytes) {
    const kb = 1024;
    if (bytes < kb * kb) return l10n.sessionChatSizeKb((bytes / kb).ceil());
    return l10n.sessionChatSizeMb((bytes / (kb * kb)).toStringAsFixed(1));
  }
}
