import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/utils/l10n_extension.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/auth/model/auth_session_status.dart';
import '../shared/widgets/app_snack_bar.dart';
import 'app_routes.dart';

/// يُخرج الطالب إن أوقف المدير حسابه والتطبيق مفتوح، لا عند الفتح التالي فقط.
/// يفحص عند الرجوع من الخلفية، وكل [interval] ما دام التطبيق ظاهراً.
/// `sessionStatus` تنهي الجلسة بنفسها عند الإيقاف، وبلا إنترنت لا تطرد أحداً.
class SuspensionGuard extends StatefulWidget {
  const SuspensionGuard({super.key, required this.child});

  /// فحص صغير لصف الطالب نفسه، فدقيقة تكفي ولا تثقل الخادم.
  static const Duration interval = Duration(minutes: 1);

  final Widget child;

  @override
  State<SuspensionGuard> createState() => _SuspensionGuardState();
}

class _SuspensionGuardState extends State<SuspensionGuard> {
  late final AppLifecycleListener _listener;
  Timer? _timer;
  bool _checking = false;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onResume: () {
        _check();
        _startTimer();
      },
      // لا فحص والتطبيق في الخلفية.
      onHide: () => _timer?.cancel(),
    );
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(SuspensionGuard.interval, (_) => _check());
  }

  Future<void> _check() async {
    if (_checking) return;
    _checking = true;
    try {
      final status = await context.read<AuthRepository>().sessionStatus();
      // الوهمي يرد signedOut دائماً، فلا نتصرف إلا بالإيقاف.
      if (!mounted || status != AuthSessionStatus.suspended) return;
      _timer?.cancel();
      final message = context.l10n.loginAccountSuspended;
      context.go(AppRoutes.login);
      showAppSnackBar(context, message);
    } finally {
      _checking = false;
    }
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
