import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_time_text.dart';
import '../../../core/utils/l10n_extension.dart';
import '../../../shared/widgets/app_marquee_text.dart';
import '../model/session_model.dart';
import 'chat_text.dart';

/// السطر تحت اسم الزميل: الموعد قبل الجلسة، و«الجلسة جارية • متبقٍ» بعدّاد
/// يتحدث كل ثانية، ثم «انتهى وقت الجلسة» أو «جلسة مكتملة».
class ChatStatusLine extends StatefulWidget {
  const ChatStatusLine({super.key, required this.session});

  final SessionModel session;

  @override
  State<ChatStatusLine> createState() => _ChatStatusLineState();
}

class _ChatStatusLineState extends State<ChatStatusLine> {
  late final Timer _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = Theme.of(context).colorScheme;
    final session = widget.session;
    final now = DateTime.now();
    final remaining = session.endsAt.difference(now);
    final (label, live) = switch (session.phaseAt(now)) {
      _ when session.status == SessionStatus.cancelled => (
        session.isNoShow
            ? l10n.sessionChatNoShowCancelled
            : l10n.sessionChatCancelled,
        false,
      ),
      SessionRoomPhase.upcoming => (
        l10n.sessionDayTime(
          context.weekday(session.startsAt),
          context.timeOfDay(session.startsAt),
        ),
        false,
      ),
      SessionRoomPhase.live when !remaining.isNegative => (
        l10n.sessionChatLive(context.clock(remaining)),
        true,
      ),
      SessionRoomPhase.live => (l10n.sessionChatTimeUp, false),
      SessionRoomPhase.rated ||
      SessionRoomPhase.closed => (l10n.sessionChatCompleted, false),
    };
    return AppMarqueeText(
      label,
      style: Theme.of(context).textTheme.labelMedium
          ?.copyWith(color: live ? colors.secondary : colors.onSurfaceVariant),
    );
  }
}
