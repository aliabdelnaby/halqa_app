import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/admin/viewmodel/admin_pending_cubit.dart';

/// يحدّث عدّاد تبويب البلاغات عند الفتح وكل دقيقة والتطبيق ظاهر وعند
/// الرجوع من الخلفية، لأن بلاغات الطلاب تصل دون إجراء من المدير.
class AdminPendingRefresher extends StatefulWidget {
  const AdminPendingRefresher({super.key, required this.child});

  static const Duration interval = Duration(minutes: 1);

  final Widget child;

  @override
  State<AdminPendingRefresher> createState() => _AdminPendingRefresherState();
}

class _AdminPendingRefresherState extends State<AdminPendingRefresher> {
  late final AppLifecycleListener _listener;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onResume: () {
        _refresh();
        _startTimer();
      },
      // لا فحص والتطبيق في الخلفية.
      onHide: () => _timer?.cancel(),
    );
    _refresh();
    _startTimer();
  }

  void _refresh() => context.read<AdminPendingCubit>().refresh();

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(AdminPendingRefresher.interval, (_) => _refresh());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
