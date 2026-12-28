import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/app_routes.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_snack_bar.dart';
import '../../auth/model/registration_model.dart';
import '../model/session_model.dart';
import '../widgets/end_session_dialog.dart';

/// فتح شات الجلسة وتقييمها فوق التبويبات، مع جنس الطالب لصياغة النصوص.
extension OpenSessionRoom on BuildContext {
  void openSessionChat(String sessionId, StudentGender gender) =>
      push(AppRoutes.sessionChat(sessionId), extra: gender);

  /// «إنهاء الجلسة»: قبل موعدها رسالة، وبعده تأكيد ثم التقييم.
  Future<void> endSession(SessionModel session, StudentGender gender) async {
    if (session.phaseAt(DateTime.now()) == SessionRoomPhase.upcoming) {
      showAppSnackBar(this, l10n.sessionNotStarted);
      return;
    }
    if (await showEndSessionDialog(this, gender) && mounted) {
      await push(AppRoutes.sessionRating(session.id), extra: gender);
    }
  }
}
