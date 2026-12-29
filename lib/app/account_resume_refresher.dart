import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../features/profile/viewmodel/account_cubit.dart';

/// يعيد تحميل الحساب بهدوء كلما رجع الطالب للتطبيق من الخلفية، لأن ما وصل
/// وهو خارجه (طلب، قبول، نقاط) قد يفوت Realtime فتبقى العدّادات قديمة.
class AccountResumeRefresher extends StatefulWidget {
  const AccountResumeRefresher({super.key, required this.child});

  final Widget child;

  @override
  State<AccountResumeRefresher> createState() => _AccountResumeRefresherState();
}

class _AccountResumeRefresherState extends State<AccountResumeRefresher> {
  late final AppLifecycleListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onResume: () => context.read<AccountCubit>().load(quiet: true),
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
