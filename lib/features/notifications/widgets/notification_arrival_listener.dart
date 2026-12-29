import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../viewmodel/unread_notifications_cubit.dart';

/// يستدعي [onArrival] كلما وصل إشعار جديد والصفحة مفتوحة، فتعيد تحميل
/// بياناتها بهدوء (طلب وارد، قبول، إلغاء جلسة...). يحتاج
/// [UnreadNotificationsCubit] فوقه، وهو فوق التبويبات وصفحات «حسابي».
class NotificationArrivalListener extends StatefulWidget {
  const NotificationArrivalListener({
    super.key,
    required this.onArrival,
    required this.child,
  });

  final void Function(BuildContext context) onArrival;
  final Widget child;

  @override
  State<NotificationArrivalListener> createState() =>
      _NotificationArrivalListenerState();
}

class _NotificationArrivalListenerState
    extends State<NotificationArrivalListener> {
  late final StreamSubscription<void> _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = context.read<UnreadNotificationsCubit>().arrivals.listen((
      _,
    ) {
      if (mounted) widget.onArrival(context);
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
