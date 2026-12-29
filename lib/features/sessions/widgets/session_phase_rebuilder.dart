import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../model/session_model.dart';

/// يعيد بناء [child] عند كل لحظة تتغير فيها مرحلة الجلسة
/// ([SessionModel.nextChangeAfter])، فيظهر «إنهاء الجلسة» و«زميلي لم يحضر»
/// ويختفي شريط «تبدأ بعد» والشات مفتوح، دون الخروج والرجوع. مؤقّت واحد
/// للحظة التالية فقط، لا كل ثانية.
class SessionPhaseRebuilder extends StatefulWidget {
  const SessionPhaseRebuilder({
    super.key,
    required this.session,
    required this.builder,
  });

  final SessionModel session;
  final WidgetBuilder builder;

  @override
  State<SessionPhaseRebuilder> createState() => _SessionPhaseRebuilderState();
}

class _SessionPhaseRebuilderState extends State<SessionPhaseRebuilder> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _schedule();
  }

  @override
  void didUpdateWidget(SessionPhaseRebuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.session != widget.session) _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    final now = DateTime.now();
    final next = widget.session.nextChangeAfter(now);
    if (next == null) return;
    _timer = Timer(next.difference(now), () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
